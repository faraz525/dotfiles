
# ZSHRC config

export ZSH=~/.oh-my-zsh
# disable oh-my-zsh themes for pure prompt
ZSH_THEME=""
source $ZSH/oh-my-zsh.sh
export ZPLUG_HOME=$(brew --prefix)/opt/zplug
source $ZPLUG_HOME/init.zsh
zplug "mafredri/zsh-async", from:github
zplug "sindresorhus/pure", use:pure.zsh, from:github, as:theme
zplug load
# Install plugins if there are plugins that have not been installed
if ! zplug check --verbose; then
    printf "Install? [y/N]: "
    if read -q; then
        echo; zplug install
    fi
fi

# Initialize nvm (Node Version Manager)
export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"  # This loads nvm
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"  # This loads nvm bash_completion

# AWS CDK Configuration (required for deployments)
# Set AWS region
export AWS_REGION="${AWS_REGION:-us-east-1}"
export CDK_DEFAULT_REGION="${CDK_DEFAULT_REGION:-$AWS_REGION}"

# Set CDK default account (will be set from AWS CLI if not already set)
if [ -z "$CDK_DEFAULT_ACCOUNT" ]; then
  # Try to get account ID from AWS CLI (only if AWS CLI is available)
  if command -v aws &> /dev/null; then
    export CDK_DEFAULT_ACCOUNT=$(aws sts get-caller-identity --query Account --output text 2>/dev/null || echo "")
  fi
fi

# Added by Antigravity
export PATH="/Users/faraz525/.antigravity/antigravity/bin:$PATH"
export PATH="$HOME/.local/bin:$PATH"


alias claude-auto='claude --dangerously-skip-permissions'
