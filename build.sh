# Builds VOID for the phone: storefront + admin packed inside one Spring Boot jar. Usage: bash build.sh
# Result: void-store-handoff/backend/target/app.jar
cd "$(dirname "$0")/void-store-handoff" || exit 1
L="$PWD/../../void-build.log"
(cd frontend && npm.cmd run build) > "$L" 2>&1 || { tail -40 "$L"; exit 1; }
W=backend/src/main/resources/static; rm -rf $W; cp -r frontend/dist $W
(cd backend && mvn.cmd -q -B -DskipTests clean package) >> "$L" 2>&1; r=$?
rm -rf $W
[ $r = 0 ] || { tail -40 "$L"; exit 1; }
cp backend/target/void-api-*.jar backend/target/app.jar
echo BUILD OK
