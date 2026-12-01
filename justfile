set minimum-version := '1.55.0'

[windows]
set shell := ["powershell.exe", "-NoLogo", "-Command"]

run:
    mvn compile
    java -cp target/classes ci553.happyshop.systemSetup.SetOrderFileSystem
    mvn exec:java -Dexec.mainClass="ci553.happyshop.systemSetup.SetDatabase"
