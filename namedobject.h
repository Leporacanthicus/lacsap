#ifndef NAMEDOBJECT_H
#define NAMEDOBJECT_H

#include "constants.h"
#include "location.h"
#include "types.h"
#include <llvm/Support/Casting.h>
#include <string>

class ExprAST;
class PrototypeAST;

class NamedObject
{
public:
    enum NamedKind
    {
	NK_Var,
	NK_Func,
	NK_Type,
	NK_Const,
	NK_Enum,
	NK_Builtin,
	NK_With,
	NK_MembFunc,
	NK_Label,
    };
    NamedObject(const Location& w, NamedKind k, const std::string& nm, Types::TypeDecl* ty)
        : kind(k), loc(w), name(nm), type(ty)
    {
    }
    virtual ~NamedObject() {}
    Types::TypeDecl*   Type() const { return type; }
    const std::string& Name() const { return name; }
    const Location     Loc() const { return loc; }
    virtual void       dump() const;
    NamedKind          getKind() const { return kind; }

private:
    NamedKind        kind;
    Location         loc;
    std::string      name;
    Types::TypeDecl* type;
};

class VarDef : public NamedObject
{
public:
    enum class Flags
    {
	Reference = 1 << 0,
	External = 1 << 1,
	Protected = 1 << 2,
	Closure = 1 << 3,
	None = 0,
	All = Reference | External | Protected | Closure,
    };

    VarDef(const Location& w, const std::string& nm, Types::TypeDecl* ty, Flags f = Flags::None)
        : NamedObject(w, NK_Var, nm, ty), flags(f), init(0)
    {
	ICE_IF(!ty, "Expect a type!");
	ICE_IF((static_cast<int>(flags) & ~static_cast<int>(Flags::All)) != 0, "Unexpected flags set");
    }
    bool        IsRef() const;
    bool        IsExternal() const;
    bool        IsProtected() const;
    bool        IsClosure() const;
    Flags       GetFlags() const { return flags; }
    ExprAST*    Init() { return init; }
    void        SetInit(ExprAST* i) { init = i; }
    static bool classof(const NamedObject* e) { return e->getKind() == NK_Var; }

private:
    Flags    flags;
    ExprAST* init;
};

constexpr VarDef::Flags operator&(const VarDef::Flags a, const VarDef::Flags b)
{
    return static_cast<VarDef::Flags>(static_cast<const int>(a) & static_cast<const int>(b));
}

constexpr VarDef::Flags operator|(const VarDef::Flags a, const VarDef::Flags b)
{
    return static_cast<VarDef::Flags>(static_cast<const int>(a) | static_cast<const int>(b));
}

constexpr VarDef::Flags operator|=(VarDef::Flags& a, const VarDef::Flags b)
{
    a = a | b;
    return a;
}

inline bool VarDef::IsRef() const
{
    return (flags & VarDef::Flags::Reference) != VarDef::Flags::None;
}
inline bool VarDef::IsExternal() const
{
    return (flags & VarDef::Flags::External) != VarDef::Flags::None;
}
inline bool VarDef::IsProtected() const
{
    return (flags & VarDef::Flags::Protected) != VarDef::Flags::None;
}
inline bool VarDef::IsClosure() const
{
    return (flags & VarDef::Flags::Closure) != VarDef::Flags::None;
}

inline bool operator<(const VarDef& lhs, const VarDef& rhs)
{
    return lhs.Name() < rhs.Name();
}

class FuncDef : public NamedObject
{
public:
    FuncDef(const Location& w, const std::string& nm, Types::TypeDecl* ty, PrototypeAST* p)
        : NamedObject(w, NK_Func, nm, ty), proto(p)
    {
	ICE_IF(!p, "Need to pass a prototype for funcdef");
    }
    PrototypeAST* Proto() const { return proto; }
    static bool   classof(const NamedObject* e) { return e->getKind() == NK_Func; }

private:
    PrototypeAST* proto;
};

class TypeDef : public NamedObject
{
public:
    TypeDef(const Location& w, const std::string& nm, Types::TypeDecl* ty, bool restr = false)
        : NamedObject(w, NK_Type, nm, ty), restricted(restr)
    {
    }
    static bool classof(const NamedObject* e) { return e->getKind() == NK_Type; }
    bool        IsRestricted() { return restricted; }

private:
    bool restricted;
};

class ConstDef : public NamedObject
{
public:
    ConstDef(const Location& w, const std::string& nm, const Constants::ConstDecl* cv)
        : NamedObject(w, NK_Const, nm, cv->Type()), constVal(cv)
    {
    }
    const Constants::ConstDecl* ConstValue() const { return constVal; }
    void                        dump() const override;
    static bool                 classof(const NamedObject* e) { return e->getKind() == NK_Const; }

private:
    const Constants::ConstDecl* constVal;
};

class EnumDef : public NamedObject
{
public:
    EnumDef(const Location& w, const std::string& nm, int v, Types::TypeDecl* ty)
        : NamedObject(w, NK_Enum, nm, ty), enumValue(v)
    {
    }
    int         Value() const { return enumValue; }
    void        dump() const override;
    static bool classof(const NamedObject* e) { return e->getKind() == NK_Enum; }

private:
    int enumValue;
};

class WithDef : public NamedObject
{
public:
    WithDef(const Location& w, const std::string& nm, ExprAST* act, Types::TypeDecl* ty)
        : NamedObject(w, NK_With, nm, ty), actual(act)
    {
    }
    ExprAST*    Actual() const { return actual; }
    void        dump() const override;
    static bool classof(const NamedObject* e) { return e->getKind() == NK_With; }

private:
    ExprAST* actual;
};

class MembFuncDef : public NamedObject
{
public:
    MembFuncDef(const Location& w, const std::string& nm, int idx, Types::TypeDecl* ty)
        : NamedObject(w, NK_MembFunc, nm, ty), index(idx)
    {
    }
    int         Index() const { return index; }
    void        dump() const override;
    static bool classof(const NamedObject* e) { return e->getKind() == NK_MembFunc; }

private:
    int index;
};

class LabelDef : public NamedObject
{
public:
    LabelDef(const Location& w, int label) : NamedObject(w, NK_Label, std::to_string(label), NULL) {};
    void        dump() const override;
    static bool classof(const NamedObject* e) { return e->getKind() == NK_Label; }
};

#endif
