# Install Procedure

## Install git
```
sudo apt-get update
sudo apt-get install git -y
```


## Generate a new ssh key

See [Github's guide](https://docs.github.com/en/github/authenticating-to-github/generating-a-new-ssh-key-and-adding-it-to-the-ssh-agent)

```
ssh-keygen -t ed25519 -C "$hostname" -f ~/.ssh/$hostname -q -N ""
cat ~/.ssh/$hostname.pub
```

## Add ssh key to local agent
```
eval "$(ssh-agent -s)"
ssh-add ~/.ssh/$hostname
echo "ssh-add ~/.ssh/$hostname" >> ~/.bash_ssh
```
## Clone this repository 
```
mkdir self
cd self
git clone git@github.com:deathtumble/bash.git
```

## Setting your Git username and email for this repository
```
git config user.name "Murray Tait"
git config user.email "6074789+deathtumble@users.noreply.github.com"
```

## Run the install script
```
./install 
```

