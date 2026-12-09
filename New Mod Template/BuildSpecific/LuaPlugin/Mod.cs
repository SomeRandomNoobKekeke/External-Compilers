using Barotrauma;
using Barotrauma.LuaCs;
using Microsoft.Xna.Framework;

namespace ExampleMod;

public partial class Mod : IAssemblyPlugin
{
  public void Initialize() => Init();

  public void OnLoadCompleted() { }
  public void PreInitPatching() { }
}