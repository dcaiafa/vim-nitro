" nitro.vim: Vim syntax file for Nitro / bag3l.
"
" Tracks bag3l's grammar (internal/parser/parser.lox and lexer.lox).

" Quit when a (custom) syntax file was already loaded
if exists("b:current_syntax")
  finish
endif

syn case match

" Braces. Transparent so that their contents get normal highlighting; also
" handles nested braces inside string/exec interpolations.
syn region nitroBlock         start="{" end="}" transparent fold

" Keywords
syn keyword nitroConditional  if else
syn keyword nitroRepeat       while
syn keyword nitroRepeat       for nextgroup=nitroForVars skipwhite
syn keyword nitroException    try catch throw
syn keyword nitroStatement    return defer yield break continue
syn keyword nitroKeyword      var
syn keyword nitroKeyword      func nextgroup=nitroFuncName skipwhite
syn keyword nitroInclude      import
syn keyword nitroOperator     and or not
syn keyword nitroBoolean      true false
syn keyword nitroConstant     nil

" for a, b in expr: the word after the loop variables (conventionally `in`).
syn match nitroForVars        "\h\w*\%(\s*,\s*\h\w*\)*" contained nextgroup=nitroForIn skipwhite
syn match nitroForIn          "\h\w*" contained

" func name(...)
syn match nitroFuncName       "\h\w*" contained

" Lambdas and other notable operators: &x -> expr, a ?? b : c, f(xs...)
syn match nitroOperator       "&\|->\|??\|\.\.\."

" Meta directives: !info {...}; !param name = ... {...}; !flag name ...;
syn match nitroMeta           "!info\>"
syn match nitroMeta           "!\%(param\|flag\)\>" nextgroup=nitroMetaName skipwhite
syn match nitroMetaName       "\h\w*" contained

" Comments
syn keyword nitroTodo         TODO FIXME XXX NOTE contained
syn match nitroComment        "\%(//\|#\).*$" contains=nitroTodo,@Spell

" Numbers: ('0' | [1-9][0-9]*) ('.' [0-9]+)?
syn match nitroNumber         "\<\%(0\|[1-9]\d*\)\%(\.\d\+\)\=\>"

" Format specifier suffix: expr %5.2f
syn match nitroFormat         "%[ +\-#.0-9]*[bcdeEfFgGoOqstUvxX]"

" Character literal: 'a', '\n', 'abc'
syn match nitroChar           "'\%(\\[nrt'\\]\|[^'\\\r\n]\+\)'"

" Strings
syn match nitroEscape         "\\\%([nrt"\\]\|x\x\x\)" contained
syn region nitroString        start=+"+ end=+"+ oneline contains=nitroEscape,@Spell

syn region nitroRawString     start="`" end="`" contains=@Spell

syn match nitroFStrEscape     "\\\%([nrt{}"\\]\|x\x\x\)" contained
syn region nitroFString       start=+\<f"+ end=+"+ contains=nitroFStrEscape,nitroInterp,@Spell

" Regex: r`...`
syn region nitroRegex         start="\<r`" end="`"

" Exec: e`cmd "arg" 'arg' ~/path {expr} {list...}`
syn match nitroExecHome       "\~" contained
syn match nitroExecDQEscape   "\\\%([nrt"\\]\|x\x\x\)" contained
syn match nitroExecSQEscape   "\\\%([nrt'\\]\|x\x\x\)" contained
syn region nitroExecDQuote    start=+"+ end=+"+ contained oneline contains=nitroExecDQEscape
syn region nitroExecSQuote    start=+'+ end=+'+ contained oneline contains=nitroExecSQEscape
syn region nitroExec          start="\<e`" end="`" contains=nitroExecHome,nitroExecDQuote,nitroExecSQuote,nitroInterp

" {expr} inside f-strings and exec expressions.
syn region nitroInterp        matchgroup=nitroInterpDelim start="{" end="}" contained contains=TOP

" Highlighting
hi def link nitroConditional  Conditional
hi def link nitroRepeat       Repeat
hi def link nitroForIn        Repeat
hi def link nitroException    Exception
hi def link nitroStatement    Statement
hi def link nitroKeyword      Keyword
hi def link nitroInclude      Include
hi def link nitroOperator     Operator
hi def link nitroBoolean      Boolean
hi def link nitroConstant     Constant
hi def link nitroFuncName     Function
hi def link nitroMeta         Special
hi def link nitroMetaName     Identifier
hi def link nitroTodo         Todo
hi def link nitroComment      Comment
hi def link nitroNumber       Number
hi def link nitroFormat       SpecialChar
hi def link nitroChar         Character
hi def link nitroString       String
hi def link nitroRawString    String
hi def link nitroFString      String
hi def link nitroEscape       SpecialChar
hi def link nitroFStrEscape   SpecialChar
hi def link nitroRegex        String
hi def link nitroExec         String
hi def link nitroExecHome     Special
hi def link nitroExecDQuote   String
hi def link nitroExecSQuote   String
hi def link nitroExecDQEscape SpecialChar
hi def link nitroExecSQEscape SpecialChar
hi def link nitroInterpDelim  Special

syn sync minlines=500

let b:current_syntax = "nitro"
