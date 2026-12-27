#ifndef OPTIONS_H
#define OPTIONS_H

#include <string>

enum EmitType
{
    Exe, // Default
    LlvmIr,
    AST,
};

enum OptLevel
{
    O0,
    O1,
    O2,
    O3,
};

enum Model
{
    m32,
    m64,
};

enum MemModel
{
    small,
    medium,
    large
};

enum Standard
{
    none,
    iso7185,
    iso10206,
};

extern int         verbosity;
extern bool        timetrace;
extern bool        disableMemcpyOpt;
extern bool        rangeCheck;
extern bool        debugInfo;
extern bool        callGraph;
extern OptLevel    optimization;
extern Model       model;
extern MemModel    memModel;
extern bool        caseInsensitive;
extern bool        dumpClosureInfo;
extern EmitType    emitType;
extern Standard    standard;
extern std::string libpath;
extern std::string outFileName;
#endif
