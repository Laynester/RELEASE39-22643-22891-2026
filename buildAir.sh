adt \
    -package \
    -storetype pkcs12 \
    -keystore cert.p12 \
    -storepass password \
    -target bundle \
    build/Habbo.app \
    obj/application.xml \
    -C build habbo.swf \
    -C build config.ini

adl obj/application.xml -C build

# java -jar compiler/flex_sdk_4/lib/adt.jar \
#     -package \
#         -tsa none \
#     -storetype pkcs12 \
#     -keystore cert.p12 \
#     -storepass password \
#     -target bundle \
#     build/Habbo.app \
#     obj/application.xml \
#     build/habbo.swf