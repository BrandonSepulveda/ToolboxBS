using System;
using System.IO;
using System.Reflection;
using System.Diagnostics;
using System.Windows.Forms;
[assembly: AssemblyVersion("5.0.0.0")]
[assembly: AssemblyProduct("ToolboxBS")]
class Toolbox {
    static string Here = AppDomain.CurrentDomain.BaseDirectory;
    static string Host = Path.Combine(Environment.SystemDirectory, @"WindowsPowerShell\v1.0\powershell.exe");
    static int Main(string[] args) {
        try {
#if SETUP
            string root = Path.Combine(Environment.GetFolderPath(Environment.SpecialFolder.LocalApplicationData), "Programs", "ToolboxBS");
            if (MessageBox.Show("Instalar o actualizar ToolboxBS en " + root + " y crear un acceso en Inicio?", "ToolboxBS 5.0 Preview", MessageBoxButtons.YesNo) != DialogResult.Yes) return 0;
            Directory.CreateDirectory(Path.Combine(root, "src"));
            Extract("App",Path.Combine(root,"ToolboxBS.exe"));
            Extract("Source",Path.Combine(root,@"src\ToolboxBS.ps1"));
            Extract("License",Path.Combine(root,"LICENSE"));
            string programs = Environment.GetFolderPath(Environment.SpecialFolder.Programs);
            dynamic shell = Activator.CreateInstance(Type.GetTypeFromProgID("WScript.Shell"));
            dynamic link = shell.CreateShortcut(Path.Combine(programs,"ToolboxBS.lnk"));
            link.TargetPath = Path.Combine(root,"ToolboxBS.exe");
            link.WorkingDirectory = root;
            link.Save();
            MessageBox.Show("Instalación finalizada. Abre ToolboxBS desde Inicio.","ToolboxBS");
            return 0;
#else
            string src = Path.Combine(Here,@"src\ToolboxBS.ps1");
            if (!File.Exists(src)) throw new FileNotFoundException("Falta src\\ToolboxBS.ps1");
            bool test = args.Length == 1 && args[0] == "--test";
            var start = new ProcessStartInfo(Host, "-NoProfile -STA -File \"" + src + "\"" + (test ? " -SelfTest" : ""));
            start.UseShellExecute = false;
            start.CreateNoWindow = test;
            start.WorkingDirectory = Here;
            using (Process child = Process.Start(start)) {
                child.WaitForExit();
                if (child.ExitCode != 0 && !test) MessageBox.Show("PowerShell no pudo abrir ToolboxBS. Revisa la política de ejecución o abre el script desde la consola.","ToolboxBS");
                return child.ExitCode;
            }
#endif
        } catch (Exception e) { MessageBox.Show(e.Message,"ToolboxBS"); return 1; }
    }
#if SETUP
    static void Extract(string key,string path) {
        using (Stream input = Assembly.GetExecutingAssembly().GetManifestResourceStream(key))
        using (FileStream file = File.Create(path)) input.CopyTo(file);
    }
#endif
}
