# typed: strict
# frozen_string_literal: true

cask "remoteble-agent" do
  version "0.16.0"
  sha256 "d92d7a78bc9cb585d5e3cd899bd7dbba8a61b1c3cd1aa47dc324957e83aa2ce3"

  url "https://github.com/Yahia-Mohammad/remote-ble/releases/download/v#{version}/remoteble-agent-rs-macos-universal.app.zip"
  name "RemoteBLE Agent"
  desc "Radio-side agent that relays BLE operations to remote clients"
  homepage "https://github.com/Yahia-Mohammad/remote-ble"

  depends_on :macos

  app "RemoteBleAgentRs.app"

  caveats <<~EOS
    The agent needs Bluetooth permission, which macOS grants to an app rather than to a
    command. Start it through LaunchServices so the grant applies:

      open -a RemoteBleAgentRs --args --port 8080

    The first launch prompts once for Bluetooth access. The build is ad-hoc signed, so its
    code identity changes with each release and the prompt returns after an upgrade.

    Point the CLI at it with:

      remoteble --endpoint ws://127.0.0.1:8080/agent agent capabilities
  EOS
end
