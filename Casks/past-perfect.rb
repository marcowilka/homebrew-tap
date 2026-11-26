cask "past-perfect" do
  version "1.3.7"
  sha256 "a861c0420f684963d7cc02a42466a0c1c8be0e8ecc87b157b66c4298444db8b3"

  url "https://pastperfect.marcowilka.de/downloads/PastPerfect-#{version}-mac.dmg"
  name "Past Perfect"
  desc "On-device photo restoration and editing"
  homepage "https://pastperfect.marcowilka.de/"

  livecheck do
    url "https://pastperfect.marcowilka.de/downloads/past-perfect.json"
    strategy :json do |json|
      json["version"]
    end
  end

  depends_on macos: :sonoma

  app "Past Perfect.app"

  zap trash: "~/Library/Containers/de.marcowilka.pastperfect.mac"
end
