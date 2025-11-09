LINUXBREW_HOME = /home/linuxbrew/.linuxbrew
ANT            = /usr/bin/ant
JENV           = $(LINUXBREW_HOME)/bin/jenv

KEYSTORE_FILE = .keystore/meu-release-key.keystore
ALIAS         = minha-chave
KEYSTORE_PASS = senha123
KEY_PASS      = senha123
VALIDITY_DAYS = 10000

N=18
N=11

PACKAGE = com.android.gles3jni
MAINACTIVITY = .GLES3JNI
MAINACTIVITY = .GLES3JNIActivity

# Identidade (dname): CN, OU, O, L, ST, C
DNAME         = CN=Usuario, OU=Dev, O=Empresa, L=Cidade, ST=Estado, C=BR

KEYTOOL_OPT   = -genkeypair \
				-deststoretype pkcs12 \
				-keystore "$(KEYSTORE_FILE)" \
				-alias "$(ALIAS)" \
				-storepass "$(KEYSTORE_PASS)" \
				-keypass "$(KEY_PASS)" \
				-keyalg RSA \
				-keysize 2048 \
				-validity "$(VALIDITY_DAYS)" \
				-dname "$(DNAME)" \
				-v

build: link
	$(ANT) debug

link: AndroidManifest.xml jni/Android.mk

AndroidManifest.xml:
	ln -s AndroidManifest-$(N).xml AndroidManifest.xml
jni/Android.mk:
	(cd jni; ln -s Android-$(N).mk Android.mk)


release:
	$(ANT) release

status:
	$(ANT) -version
	$(JENV) version

deploy: key release installr start

install: installd
installr:
	$(ANT) installr
installd:
	$(ANT) installd
uninstall:
	adb uninstall `xmlstarlet select -T -t -v "//manifest/@package" -n AndroidManifest.xml`
up:
	adb shell am start -n $(PACKAGE)/$(MAINACTIVITY)

clean:
	rm -rf .keystore
	$(ANT) clean
	rm AndroidManifest.xml jni/Android.mk
	rm -rf libs obj

key:
	mkdir .keystore
	keytool  $(KEYTOOL_OPT)

