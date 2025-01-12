# My standard installation for Linux

## Installation procedure

### git

```bash
sudo apt-get update
sudo apt-get install git -y
```

### Generate a new ssh key

See [Github's guide](https://docs.github.com/en/github/authenticating-to-github/generating-a-new-ssh-key-and-adding-it-to-the-ssh-agent)

```bash
ssh-keygen -t ed25519 -C "$hostname" -f ~/.ssh/$hostname -q -N ""
cat ~/.ssh/$hostname.pub
```

### Add ssh key to local agent

```bash
eval "$(ssh-agent -s)"
ssh-add ~/.ssh/$hostname
echo "ssh-add ~/.ssh/$hostname" >> ~/.bash_ssh
```

### Clone this repository

```bash
mkdir self
cd self
git clone git@github.com:deathtumble/bash.git
```

### Setting your Git username and email for this repository

```bash
git config user.name "Murray Tait"
git config user.email "6074789+deathtumble@users.noreply.github.com"
```

### Run the install script

```bash
make install-all
```

## The updating the installed software

### Updated with the Ubuntu Software Updater

#### Terraform

<https://developer.hashicorp.com/terraform/tutorials/aws-get-started/install-cli>

#### Google Chrome

<https://support.google.com/chrome/a/answer/9025903?hl=en>

### Slack

<https://slack.com/intl/en-gb/help/articles/212924728-Download-Slack-for-Linux--beta->

### Updated with this repositories upgrade script

Please run `./upgrade` for execute the following upgrades.

#### Remmina

<https://remmina.org/how-to-install-remmina/>

#### NVM

<https://github.com/nvm-sh/nvm>

#### Yarn

<https://classic.yarnpkg.com/lang/en/docs/install/#debian-stable>

#### Google Cloud CLI

<https://cloud.google.com/sdk/gcloud>

#### Cloud SQL Auth Proxy

<https://cloud.google.com/sql/docs/mysql/sql-proxy>

#### Github CLI

<https://github.com/cli/cli>

#### Python 3

<https://www.python.org/downloads/>

#### PyEnv

<https://github.com/pyenv/pyenv>

#### Corsair keyboard Driver

<https://github.com/ckb-next/ckb-next>

#### SDKMan

<https://sdkman.io/install>

#### Docker

<https://docs.docker.com/>

### These can be updated manually as required

#### Packer

<https://developer.hashicorp.com/packer/install>

#### Node

<https://nodejs.org/en/download>

#### Github Hub, a git extension

See <https://hub.github.com/> for update installation

### These can be updated manually using SdkMan as required

For example update using the commands

```bash
sdk list gradle
sdk install groovy $version
sdk default groovy $version
```

### JMeter

<https://jmeter.apache.org/>

#### Liquibase

<https://www.liquibase.com/>

#### Kotlin

<https://kotlinlang.org/>

#### Java

<https://www.java.com/en/>

#### Grails

<https://grails.org/>

#### Groovy

<https://groovy-lang.org/>

#### Gradle

<https://gradle.org/>

#### Maven

<https://maven.apache.org/download.cgi>

### These should be updated manually

#### VSCode

The attached script `./upgrade_vscode` will re-install vscode to the latest version.

#### Starship cross-shell prompt

The latest version can be found [here](https://github.com/starship/starship/tags)

Install the latest version for your system:

```bash
curl -sS https://starship.rs/install.sh | sh
```

#### GoLang

The latest version can be found [here](https://go.dev/doc/install)

#### The Fuck

<https://github.com/nvbn/thefuck?tab=readme-ov-file#installation>

The latest version can be found [here](https://github.com/nvbn/thefuck/tags)

#### ARM Packer

<https://github.com/mkaczanowski/packer-builder-arm>

The latest version can be found [here](https://github.com/mkaczanowski/packer-builder-arm/tags)
