protoc --proto_path=proto-src/ --go_out=gen/ proto-src/consts/*
protoc --proto_path=proto-src/ --go_out=gen/ proto-src/messages/*
protoc --proto_path=proto-src/ --go_out=plugins=grpc:gen/ proto-src/services/*

echo ""
echo "####################################"
echo "# Fixing imports to work with go mod"
echo "####################################"
echo ""
# Need to clean up services to work with go mod
for f in gen/messages/*; do
  echo ${f}
  awk '{sub(/"messages"/,"\"bitbucket.org/project-alkemi/common-pkg/gen/messages\"")}1'  ${f} > temp.txt && mv temp.txt  ${f}
  awk '{sub(/"consts"/,"\"bitbucket.org/project-alkemi/common-pkg/gen/consts\"")}1'  ${f} > temp.txt && mv temp.txt  ${f}
done

for f in gen/services/*; do
  echo ${f}
  awk '{sub(/"messages"/,"\"bitbucket.org/project-alkemi/common-pkg/gen/messages\"")}1'  ${f} > temp.txt && mv temp.txt  ${f}
  awk '{sub(/"consts"/,"\"bitbucket.org/project-alkemi/common-pkg/gen/consts\"")}1'  ${f} > temp.txt && mv temp.txt  ${f}
done
