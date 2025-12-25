import QtQuick 2.12
import org.kde.plasma.plasma5support 2.0 as P5Support

P5Support.DataSource {
  engine: "executable"
  connectedSources: []
  onNewData: (sourceName, data) => {
    disconnectSource(sourceName)
  }

  function exec(cmd) {
    return connectSource(cmd)
  }
}
