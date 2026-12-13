# A NixOS Config for Gaming & LLM VMs

This is a customized nixos flake based configuration for a virtual machine that is intended for gaming and local LLM inference. 

It uses a modular set up to make it easy to plug in and unplug certain features for troubleshooting and configuration edits. 

Currently based on an AMD 9070 Card, running steam/proton, as well as ollama/huggingface models.

### TO ADD/FINISH
- Dedicated Odysseus module
- Add sops secrets for passwords and auth after modules are functional
- A full fledged desktop experience (currently just a barebones i3 config)
    - working on a sway config with status bars and other desktop features
