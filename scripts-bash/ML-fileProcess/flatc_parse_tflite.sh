#!/bin/env bash
function install(){
	apt install flatbuffers-compiler #install flatc
	wget https://github.com/PINTO0309/tflite2tensorflow/raw/main/schema/schema.fbs
}

print_tflite_schema() {
# heredoc 用 <<'EOF'（带引号）而不是 <<EOF，这样 $ 等字符不会被 shell 展开
    cat <<'EOF'
Model (root)
├── version
├── operator_codes : [OperatorCode]
├── subgraphs      : [SubGraph]
│   ├── tensors    : [Tensor]        <- name/shape/type/buffer
│   ├── operators  : [Operator]      <- opcode/inputs/outputs/attrs
│   ├── inputs     : [int]
│   └── outputs    : [int]
├── description
├── buffers        : [Buffer]        <- 权重数据在这里
└── metadata       : [Metadata]
EOF
}


_modelfile=${1:-nothing}

CMD="flatc --json --raw-binary schema.fbs -- ${_modelfile}"
CMD="flatc --json --strict-json --raw-binary schema.fbs -- ${_modelfile}" # with '--strict-json' will make output's key has quotation mark
echo "CMD=${CMD}"
eval ${CMD}
echo -e '--------------'"\n"
print_tflite_schema;

echo "done"
