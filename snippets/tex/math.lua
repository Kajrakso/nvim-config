local function math()
    return vim.api.nvim_eval('vimtex#syntax#in_mathzone()') == 1
end


local function not_math()
    return not math()
end

return {
    -- math mode
    s("mi", fmta("\\( <> \\)", i(1))),
    s("md", fmta("\\[\n\t<>\n\\]", i(1))),

    s("ff", fmta("\\frac{<>}{<>}", {i(1), i(2),}),
        {condition=math, show_condition=math}),

    -- ----- calculus
    s("part", fmta("\\frac{\\partial{<>}}{\\partial{<>}}", {i(1), i(2)}),
        {condition=math, show_condition=math}),
    s("dd", fmta("\\frac{\\mathrm{d}<>}{\\mathrm{d}<>}", {i(1), i(2)}),
        {condition=math, show_condition=math}),
    s("diff", fmta("\\,\\mathrm{d}<>", {i(1)}),
        {condition=math, show_condition=math}),

    -- integrals
    s("int", fmta("\\int_{<>}^{<>}", {i(1), i(2)}),
        {condition=math, show_condition=math}),
    s("int", fmta("\\int_{<>}^{<>}", {i(1), i(2)}),
        {condition=math, show_condition=math}),
    s("iint", fmta("\\iint_{<>}^{<>}", {i(1), i(2)}),
        {condition=math, show_condition=math}),
    s("oint", fmta("\\oint_{<>}", {i(1)}),
        {condition=math, show_condition=math}),

    s("sum", fmta("\\sum_{<>}^{<>}", {i(1), i(2)}),
        {condition=math, show_condition=math}),
    s("lim", fmta("\\lim_{<>}", {i(1)}),
        {condition=math, show_condition=math}),
    s("Res", fmta("\\underset{z=<>}{\\operatorname{Res}}f(z) = <>", {i(1), i(2)}),
        {condition=math, show_condition=math}),



    -- -------- linear algebra
    s("vec", fmta("\\vec{<>}", {i(1)}),
        {condition=math, show_condition=math}),
    s("dot", fmta("\\dot{<>}", {i(1)}),
        {condition=math, show_condition=math}),
    s("ddot", fmta("\\ddot{<>}", {i(1)}),
        {condition=math, show_condition=math}),

    s("ker", fmta(" \\text{ker} \\, <> ", {i(1)}),
        {condition=math, show_condition=math}),
    s("ran", fmta(" \\text{ran} \\, <> ", {i(1)}),
        {condition=math, show_condition=math}),

    s("ip", fmta("\\langle <>, <> \\rangle", {i(1), i(2)}),
        {condition=math, show_condition=math}),

    -- common functions
    s("ln", fmta("\\ln{<>}", {i(1)}),
        {condition=math, show_condition=math}),

    -- math fonts and text
    s("cal", fmta("\\mathcal{<>}", {i(1)}),
        {condition=math, show_condition=math}),
    s("bf", fmta("\\mathbf{<>}", {i(1)}),
        {condition=math, show_condition=math}),
    s("bb", fmta("\\mathbb{<>}", {i(1)}),
        {condition=math, show_condition=math}),
    s("txt", fmta("\\text{<>}", {i(1)}),
        {condition=math, show_condition=math}),

    -- symbols and set notation
    s("->", fmta(" \\to ", {}),
        {condition=math, show_condition=math}),
    s("|->", fmta(" \\mapsto ", {}),
        {condition=math, show_condition=math}),
    s("c->", fmta(" \\hookrightarrow ", {}),
        {condition=math, show_condition=math}),
    s("c-->", fmta(" \\longhookrightarrow ", {}),
        {condition=math, show_condition=math}),
    s("-->", fmta(" \\longrightarrow ", {}),
        {condition=math, show_condition=math}),
    s("|-->", fmta(" \\longmapsto ", {}),
        {condition=math, show_condition=math}),
    s("->>", fmta(" \\twoheadrightarrow ", {}),
        {condition=math, show_condition=math}),
    s("-->>", fmta(" \\longtwoheadrightarrow ", {}),
        {condition=math, show_condition=math}),
    s("=>", fmta(" \\Rightarrow ", {}),
        {condition=math, show_condition=math}),


    s("set|", fmta("\\{ <> \\mid <> \\} ", {i(1), i(2)}),
        {condition=math, show_condition=math}),

    s("set", fmta("\\{ <> \\} ", {i(1)}),
        {condition=math, show_condition=math}),

    s("sub", fmta("\\subset ", {}),
        {condition=math, show_condition=math}),

    s("subeq", fmta("\\subseteq ", {}),
        {condition=math, show_condition=math}),

    s("c", fmta("\\mathsf{c} ", {}),
        {condition=math, show_condition=math}),



    s("inv", fmta(" {<>}^{-1} ", {i(1)}),
        {condition=math, show_condition=math}),
    s("pow", fmta(" {<>}^{<>} ", {i(1), i(2)}),
        {condition=math, show_condition=math}),


    -- winning
    s("qed", fmta(" \\hfill \\( \\square \\) ", {}),
        {condition=not_math, show_condition=not_math}),


}
