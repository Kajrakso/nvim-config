local function not_math()
    return vim.api.nvim_eval('vimtex#syntax#in_mathzone()') ~= 1
end

return {
    s("beg", fmta([[
\begin{<>}
    <>
\end{<>}
]]
,{ i(1), i(0), rep(1)})),

    s("pac", fmta([[
        \usepackage{<>}
        <>]], {i(1), i(0)})),

    s("sec", fmta([[
        \section{<>}
        <>]], {i(1), i(0)})),

    s("ssec", fmta([[
        \subsection{<>}
        <>]], {i(1), i(0)})),

    s("ncom", fmta([[
        \newcommand{<>}{<>}
        <>]], {i(1), i(2), i(0)})),

    -- text
    s("bf", fmta("\\textbf{<>}", {i(1)}),
      {show_condition=not_math, condition=not_math}),
    s("it", fmta("\\textit{<>}", {i(1)}),
      {show_condition=not_math, condition=not_math}),
}
