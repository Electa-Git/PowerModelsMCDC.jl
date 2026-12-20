module PowerModelsMCDC


    ## Imports

    import JuMP
    import InfrastructureModels as _IM
    import PowerModels as _PM


    ## Includes

    include("core/data.jl")
    include("core/base.jl")
    include("core/constraint.jl")
    include("core/objective.jl")
    include("core/multiconductor.jl")
    include("core/constraint_template.jl")
    include("core/variable_mcdcgrid.jl")
    include("core/variableconv_mc.jl")
    include("core/solution.jl")

    include("formdcgrid/acp.jl")
    include("formdcgrid/dcp.jl")

    include("formconv/acp.jl")
    include("formconv/acr.jl")
    include("formconv/dcp.jl")
    include("formconv/shared.jl")

    include("prob/mcdcopf.jl")

    include("io/parse.jl")


    ## Exports

    # The following items are exported for user-friendlyness when calling
    # `using PowerModelsMCDC`, so that users do not need to import JuMP to use a solver with
    # PowerModelsMCDC.
    import JuMP: optimizer_with_attributes
    export optimizer_with_attributes

    import JuMP: TerminationStatusCode, ResultStatusCode
    export TerminationStatusCode, ResultStatusCode

    for status_code_enum in [TerminationStatusCode, ResultStatusCode]
        for status_code in instances(status_code_enum)
            @eval import JuMP: $(Symbol(status_code))
            @eval export $(Symbol(status_code))
        end
    end

end
