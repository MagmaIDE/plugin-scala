# Pure-Janet JetBrains-style language intelligence for scala.

(def- scala-keywords ["abstract" "case" "catch" "class" "def" "do" "else" "enum" "export" "extends" "false" "final" "finally" "for" "given" "if" "implicit" "import" "inline" "lazy" "match" "new" "null" "object" "opaque" "open" "override" "package" "private" "protected" "return" "sealed" "super" "then" "this" "throw" "trait" "transparent" "true" "try" "type" "using" "val" "var" "while" "with" "yield"])
(def- scala-stdlib ["println" "List" "Seq" "Vector" "Map" "Set" "Option" "Some" "None" "Either" "Future" "Try"])
(def- scala-symbol-rules [["def " "function"] ["class " "class"] ["case class " "struct"] ["trait " "interface"] ["object " "module"] ["enum " "enum"] ["package " "module"]])
(def- scala-import-prefixes ["import "])

(lang-intel/define "scala"
  {:keywords scala-keywords
    :completions (janet-intel/context-completions "scala" scala-stdlib)
    :formatter (fn [text &] (janet-format/brace text {:indent 2}))
    :analyze (fn [buf path text]
               (janet-intel/analyze-text "scala" buf path text scala-symbol-rules scala-import-prefixes))
    :hover (janet-intel/hover-with-ast "scala")
    :inspections [(janet-intel/todo-inspection "scala")
                  (janet-intel/trailing-ws-inspection "scala")]
    :intentions [(janet-intel/flip-eq-intention "scala")
                 (janet-intel/doc-comment-intention "scala" "//")]})
