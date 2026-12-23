# Layers Homebrew tap

Install the [Layers CLI](https://github.com/Building-Blocks-For-eCommerce/layers-cli) from source on macOS or Linux.

```sh
brew install building-blocks-for-ecommerce/tap/layers
layers version
```

If Homebrew prompts for trust, review [the formula](Formula/layers.rb) before approving it. Use `type -a layers` to check for an older manual installation on your PATH.

## Try the starter

```sh
layers init my-functions
cd my-functions
npm ci --ignore-scripts
layers doctor
layers functions check --all
```

See the [starter guide](https://github.com/Building-Blocks-For-eCommerce/layers-functions-starter) for store login and deployment.

## Update

```sh
brew update
brew upgrade building-blocks-for-ecommerce/tap/layers
```

## Maintain the formula

For each stable CLI tag, verify the GitHub source archive against the tagged tree and update the URL and SHA-256 in `Formula/layers.rb`. Test the installed command and generated shell completions on macOS and Linux.
