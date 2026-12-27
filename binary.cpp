#include "binary.h"
#include "expr.h"
#include "options.h"
#include "trace.h"
#pragma clang diagnostic push
#pragma clang diagnostic ignored "-Wunused-function"
#include <llvm/CodeGen/CommandFlags.h>
#pragma clang diagnostic pop
#include <iostream>
#include <llvm/Analysis/TargetLibraryInfo.h>
#include <llvm/IR/DataLayout.h>
#include <llvm/IR/LegacyPassManager.h>
#include <llvm/IR/LLVMContext.h>
#include <llvm/MC/TargetRegistry.h>
#include <llvm/Pass.h>
#include <llvm/Support/CodeGen.h>
#include <llvm/Support/FileSystem.h>
#include <llvm/Support/FormattedStream.h>
#include <llvm/Support/TargetSelect.h>
#include <llvm/Support/ToolOutputFile.h>
#include <llvm/Target/TargetMachine.h>
#include <llvm/TargetParser/Host.h>
#include <llvm/TargetParser/SubtargetFeature.h>
#include <llvm/TargetParser/TargetParser.h>
#include <llvm/TargetParser/Triple.h>
#include <system_error>

static llvm::codegen::RegisterCodeGenFlags CGF;

std::string GetFeatureString()
{
    std::vector<std::string> mattrs = llvm::codegen::getMAttrs();
    llvm::SubtargetFeatures  Features;
    for (auto m : mattrs)
    {
	Features.AddFeature(m);
    }
    return Features.getString();
}

static llvm::ToolOutputFile* GetOutputStream(const std::string& filename)
{
    // Open the file.
    std::error_code          error;
    llvm::sys::fs::OpenFlags OpenFlags = llvm::sys::fs::OF_None;
    llvm::ToolOutputFile*    FDOut = new llvm::ToolOutputFile(filename, error, OpenFlags);
    if (error)
    {
	std::cerr << error << '\n';
	delete FDOut;
	return 0;
    }

    return FDOut;
}

static void CreateObject(llvm::Module* module, const std::string& objname)
{
    TIME_TRACE();
    llvm::InitializeAllTargets();
    llvm::InitializeAllTargetMCs();
    llvm::InitializeAllAsmPrinters();
    llvm::InitializeAllAsmParsers();

    std::string         error;
    llvm::Triple        triple = llvm::Triple(module->getTargetTriple());
    const llvm::Target* target = llvm::TargetRegistry::lookupTarget(triple, error);

    if (!target)
    {
	std::cerr << "Error, could not find target: " << error << std::endl;
	return;
    }

    std::string mcpu = llvm::codegen::getMCPU();
    if (mcpu == "native")
    {
	mcpu = llvm::sys::getHostCPUName().str();
    }

    llvm::TargetOptions                  options;
    std::string                          featuresStr = GetFeatureString();
    std::unique_ptr<llvm::TargetMachine> tm(
        target->createTargetMachine(triple, mcpu, featuresStr, options, llvm::Reloc::PIC_));

    ICE_IF(!tm, "Error: Could not create targetmachine.");

    tm->setCodeModel(module->getCodeModel().value_or(llvm::CodeModel::Small));

    llvm::legacy::PassManager           PM;
    llvm::TargetLibraryInfoWrapperPass* TLI = new llvm::TargetLibraryInfoWrapperPass(triple);
    PM.add(TLI);

    std::unique_ptr<llvm::ToolOutputFile> Out(GetOutputStream(objname));
    if (!Out)
    {
	std::cerr << "Could not open file ... " << std::endl;
	return;
    }

    llvm::raw_pwrite_stream* OS = &Out->os();

    if (tm->addPassesToEmitFile(PM, *OS, nullptr, llvm::CodeGenFileType::ObjectFile, false))
    {
	std::cerr << objname
	          << ": target does not support generation of this"
	             " file type!\n";
	return;
    }
    PM.run(*module);
    Out->keep();
}

static std::string replace_ext(const std::string& origName, const std::string& expectedExt,
                               const std::string& newExt)
{
    if (origName.substr(origName.size() - expectedExt.size()) != expectedExt)
    {
	std::cerr << "Could not find extension..." << std::endl;
	exit(1);
    }
    return origName.substr(0, origName.size() - expectedExt.size()) + newExt;
}

static bool CreateExeFile(llvm::Module* module, const std::string& filename)
{
    std::string objname = (outFileName.empty()) ? replace_ext(filename, ".pas", ".o") : outFileName + ".o";
    std::string exename = replace_ext(objname, ".o", "");
    std::string modelStr;

// Order matters here: clang, being gcc-compatible, will have __GNUC__ defined.
#ifdef __clang__
    std::string compiler = "clang";
#elif defined(__GNUC__)
    std::string compiler = "gcc";
#endif
    if (model == m32)
    {
	modelStr = "-m32";
    }

    CreateObject(module, objname);
    std::string verboseflags;
    if (verbosity)
    {
	verboseflags = " -v";
    }
    std::string debugFlag;
    if (debugInfo)
    {
	debugFlag = " -g";
    }
    std::string memModelStr = " -mcmodel=";
    switch (memModel)
    {
    case small:
	memModelStr += "small ";
	break;
    case medium:
	memModelStr += "medium -Wl,--no-relax ";
	break;
    case large:
	memModelStr += "large -Wl,--no-relax ";
	break;
    default:
	ICE("Unknown memory model value");
	break;
    }

    std::string cmd = compiler + " " + modelStr + memModelStr + verboseflags + " " + objname + " -L\"" +
                      libpath + "\" -lruntime" + modelStr + debugFlag + " -lm -o " + exename;
    if (verbosity)
    {
	std::cerr << "Executing final link command: " << cmd << std::endl;
    }
    int res = system(cmd.c_str());
    if (res != 0)
    {
	std::cerr << "Error: " << res << std::endl;
	return false;
    }
    return true;
}

bool CreateBinary(llvm::Module* module, const std::string& filename, EmitType emit)
{
    TIME_TRACE();
    switch (emit)
    {
    case Exe:
	return CreateExeFile(module, filename);

    case LlvmIr:
    {
	std::string                           irName = replace_ext(filename, ".pas", ".ll");
	std::unique_ptr<llvm::ToolOutputFile> Out(GetOutputStream(irName));
	llvm::formatted_raw_ostream           FOS(Out->os());
	module->print(FOS, 0);
	Out->keep();
	return true;
    }
    break;

    default:
	ICE("Unknown output type");
    };
    return false;
}

llvm::Module* CreateModule()
{
    llvm::InitializeNativeTarget();

    // Todo: Give the module a name.
    llvm::Module* module = new llvm::Module("TheModule", theContext);

    llvm::Triple triple(llvm::sys::getDefaultTargetTriple());
    if (model == m32)
    {
	triple = triple.get32BitArchVariant();
    }
    else
    {
	triple = triple.get64BitArchVariant();
    }
    module->setTargetTriple(triple);
    std::string         error;
    const llvm::Target* target = llvm::TargetRegistry::lookupTarget(triple, error);
    if (!target)
    {
	std::cerr << "Error, could not find target: " << error << std::endl;
	return 0;
    }

    llvm::CodeModel::Model cm;
    switch (memModel)
    {
    case small:
	cm = llvm::CodeModel::Small;
	break;
    case medium:
	cm = llvm::CodeModel::Medium;
	break;
    case large:
	cm = llvm::CodeModel::Large;
	break;
    default:
	ICE("Unknown memory model value");
	break;
    }

    std::string                          featuresStr = GetFeatureString();
    llvm::TargetOptions                  options;
    std::string                          mcpu = llvm::codegen::getMCPU();
    std::unique_ptr<llvm::TargetMachine> tm(
        target->createTargetMachine(triple, mcpu, featuresStr, options, llvm::Reloc::Static));
    ICE_IF(!tm, "Could not create TargetMachine");
    const llvm::DataLayout dl = tm->createDataLayout();
    module->setDataLayout(dl);
    module->setCodeModel(cm);
    return module;
}
