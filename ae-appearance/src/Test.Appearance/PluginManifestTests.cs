using System.IO;
using System.Reflection;
using System.Text.Json;
using Editors.Appearance;
using Shared.Core.Plugins;

namespace Test.Appearance;

public class PluginManifestTests
{
    [Test]
    public void Folder_output_matches_assembly_and_host()
    {
        var assembly = typeof(AppearancePlugin).Assembly;
        var output = GetType().Assembly.GetCustomAttributes<AssemblyMetadataAttribute>()
            .Single(attribute => attribute.Key == "AppearancePluginOutputFolder").Value!;
        var manifest = PluginManifest.Parse(File.ReadAllText(Path.Combine(output, PluginManifest.FileName)));
        var info = new AppearancePlugin().Info;
        var version = assembly.GetCustomAttribute<AssemblyInformationalVersionAttribute>()!.InformationalVersion.Split('+')[0];
        var hostVersion = typeof(AssetEditor.App).Assembly.GetName().Version!.ToString(3);

        Assert.Multiple(() =>
        {
            Assert.That(manifest.Id, Is.EqualTo(info.Id));
            Assert.That(manifest.Name, Is.EqualTo(info.Name));
            Assert.That(manifest.Version, Is.EqualTo(version));
            Assert.That(manifest.AssetEditorVersion, Is.EqualTo(hostVersion));
            Assert.That(manifest.EntryAssembly, Is.EqualTo("Editors.Appearance.dll"));
            Assert.That(manifest.DependsOn, Is.Empty);
            Assert.That(manifest.Description, Is.Not.Null.And.Not.Empty);
            Assert.That(manifest.Author, Is.Not.Null.And.Not.Empty);
            Assert.That(File.Exists(Path.Combine(output, "Editors.Appearance.deps.json")), Is.True);
            Assert.That(File.Exists(Path.Combine(output, "Editors.Appearance.pdb")), Is.True);
            Assert.That(Directory.GetFiles(output, "*.dll").Select(Path.GetFileName),
                Is.EquivalentTo(new[] { manifest.EntryAssembly }));
        });
    }

    [Test]
    public void Every_language_contains_the_same_nonempty_keys()
    {
        var translations = new[] { "En", "Cn", "Fr" }.Select(language =>
        {
            using var resource = typeof(AppearancePlugin).Assembly.GetManifestResourceStream($"Language_{language}.json");
            Assert.That(resource, Is.Not.Null, language);
            return JsonSerializer.Deserialize<Dictionary<string, string>>(resource!)!;
        }).ToArray();

        Assert.Multiple(() =>
        {
            Assert.That(translations[0], Does.ContainKey("MenuBar.Appearance.Open"));
            Assert.That(translations[1].Keys, Is.EquivalentTo(translations[0].Keys));
            Assert.That(translations[2].Keys, Is.EquivalentTo(translations[0].Keys));
            Assert.That(translations.SelectMany(dict => dict.Values), Has.None.Empty);
            Assert.That(translations[2]["Appearance.Kitbash.Outliner"], Is.EqualTo("Scène"));
        });
    }
}
