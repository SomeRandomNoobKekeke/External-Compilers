using Barotrauma;
using Microsoft.Xna.Framework;

namespace ExampleMod;

public partial class Mod
{
  public void Init()
  {
    DebugConsole.NewMessage("Plugin loaded", Color.Lime);
  }

  public void Dispose()
  {
    DebugConsole.NewMessage("Plugin unloaded", Color.Red);
  }
}