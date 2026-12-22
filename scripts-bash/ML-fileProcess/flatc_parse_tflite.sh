#!/bin/env bash
function install(){
	apt install flatbuffers-compiler #install flatc
	wget https://github.com/PINTO0309/tflite2tensorflow/raw/main/schema/schema.fbs
}
_modelfile=${1:-nothing}

CMD="flatc --json --raw-binary schema.fbs -- ${_modelfile}"
echo "CMD=${CMD}"
eval ${CMD}

echo "done"
