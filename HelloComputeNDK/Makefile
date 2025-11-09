LINUXBREW_HOME = /home/linuxbrew/.linuxbrew
ANT            = /usr/bin/ant
JENV           = $(LINUXBREW_HOME)/bin/jenv

KEYSTORE_FILE = .keystore/meu-release-key.keystore
ALIAS         = minha-chave
KEYSTORE_PASS = senha123
KEY_PASS      = senha123
VALIDITY_DAYS = 10000

PACKAGE = $(shell xmlstarlet select -T -t -v "//manifest/@package" -n AndroidManifest.xml)
MAINACTIVITY = $(shell xmlstarlet select -T -t -v "//manifest/@package" -n AndroidManifest.xml)$(shell xmlstarlet select -T -t -v "//application/activity/@android:name" -n AndroidManifest.xml)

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

build:
	$(ANT) debug
release:
	$(ANT) release

status:
	$(ANT) -version
	$(JENV) version
	echo adb shell am start -n $(PACKAGE)/$(MAINACTIVITY)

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

start:
	./controle.sh $(PACKAGE) $(MAINACTIVITY) start
stop:
	./controle.sh $(PACKAGE) $(MAINACTIVITY) stop
restart:
	./controle.sh $(PACKAGE) $(MAINACTIVITY) restart
log:
	./controle.sh $(PACKAGE) $(MAINACTIVITY) log

clean:
	rm -rf .keystore
	$(ANT) clean
	rm -rf libs obj

key:
	mkdir .keystore
	keytool  $(KEYTOOL_OPT)

