
using l_misc;
using l_exec;

public class Package : GLib.Object {
	public string name;
	public string vers;
	public string arch;
	public bool is_installed = false;
	public static Gee.ArrayList<Package> pacman_list = new Gee.ArrayList<Package>();

	public static void initialize() {
		new Package();
	}

	public Package(string nm="", string vs="", string ar="") {
		vprint("Package("+nm+","+vs+","+ar+")",4);
		name = nm;
		vers = vs;
		arch = ar;
	}

	// get installed packages from pacman
	public static void mk_pacman_list() {
		vprint("mk_pacman_list()",3);
		pacman_list.clear();
		string std_out, std_err;
		exec_sync_argv({"pacman", "-Q"}, out std_out, out std_err);
		if (std_out!=null) foreach (var row in std_out.split("\n")) {
			var x = row.split(" ");
			if (x.length < 2) continue;
			if (!x[0].has_prefix("linux")) continue;
			string pkg_arch = (LinuxKernel.NATIVE_ARCH != null && LinuxKernel.NATIVE_ARCH.length > 0) ? LinuxKernel.NATIVE_ARCH : "x86_64";
			pacman_list.add(new Package(x[0].strip(), x[1].strip(), pkg_arch));
		}
		if (pacman_list.size<1) vprint(_("!!! Error running %s").printf("pacman")+": \n"+std_err,1,stderr);
	}

}
