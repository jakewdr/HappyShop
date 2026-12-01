set minimum-version := '1.55.0'

[windows]
set shell := ["powershell.exe", "-NoLogo", "-Command"]

run:
    mvn compile
    mvn javafx:run

db:
    mvn exec:java -Dexec.mainClass="ci553.happyshop.systemSetup.SetDatabase"
