Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798115145;
	b=nsSCcZZde89WCt+bTXoUB4QkSBsj1vFXjTL+0tdDaVCQ/ZndWodLHSPftphEUzIxdn8D
	 AyAwh0kNayG8VKRAOqmkxCUeAKOtZV9sgO/IxNuJ+QVKmjAwwGSVvlwnWEwpKwHO55fnY
	 Ys9TYXlbiiStcQQ2IYfltSoqksnIep9utIobeL3ZGSKMY/3uvSvnUgoCzE6WLlan4mDGH
	 ZobN7wSjpS1dWdjxkZX/9JxeEo/+XOsOLIY1gEZOg386XZ8ddxoNzSFzNDYVIb9WbY528
	 HzZaxgvIpChs0FwaEFQnPQ3A7yxvo4QsWGUFTr4Hz8fk8xSlEsDMvB3didRJb+7QltQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798115145;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=unIBVR/xwmyemwiGgSBFEtEfO6e0qx6Z3DtNxfPtGGk=;
	b=o13ctDKyQUduU0KTTMB8QniojxVxrZLBlkcIVsta/9uxAM0+EBXjN0yPPaovN1dUjcTp
	 DVl2MEgYfsPpb9OdR+GsyOLEXkfDlsODQk9lL7NDJgR8+wRjC0mnL+v9PiN1pteohMFDj
	 kinofA3FG2eaBbr72CaTiLCXpa4StMKCvWkJhlxNYbWcchbxfCwywPC+/w7TSXt/uzVMX
	 Rx66YwbsVD/9oQ0hDYytBITPjhjT+k2lm9wuGHfdOj3dE+dLQcAeUUH1QvJh7qW3Yvwv+
	 UbI6q3hD1/AkDhUrAau0tySuKQHE+BVTMNpvhFLpxVub8yf/IWDkcJIebRJimDC2Dbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DP+Wvtn7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 173E1606A337;
	Thu, 24 Dec 2026 12:25:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DP+Wvtn7
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 631731F000DD;
	Thu, 24 Dec 2026 12:25:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798115144;
	bh=unIBVR/xwmyemwiGgSBFEtEfO6e0qx6Z3DtNxfPtGGk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=DP+Wvtn7H13rD5Cz75KJYixortrVn3zXPBDS8rH6AMLx5MWpOv/7/dhqVyWSelf4V
	 0WH/FR/qgtj8IlYlDe7KGmQv7Vi7yWy6VL/yCCLcr1Fv6VXVTuaLVlSWT0XPiH+3ve
	 AYgECfN9TcVykbowmMo4Ss0rKuxmerrDNXK72WfA6gmT9VWgYZ2F+wNXiopwC5PqyH
	 3O49kr7MOIBz05WuqGsUI58orVh7mbcschXS3nF25/wUZlNY/rqqNKGkrXhhX0ZbYC
	 SI8LcyzE05DITWAn4RprBprvjvWCse6xR7TN9/dHgkiyQBqe2sxkCxSbosPTQ5ZRsc
	 su5tbKfzsCLrw==
From: Jarkko Sakkinen <jarkko@kernel.org>
To: linux-integrity@vger.kernel.org
Cc: Jarkko Sakkinen <jarkko@kernel.org>,
	David Howells <dhowells@redhat.com>,
	Eric Biggers <ebiggers@kernel.org>,
	James Bottomley <James.Bottomley@HansenPartnership.com>,
	James Morris <jmorris@namei.org>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Mimi Zohar <zohar@linux.ibm.com>,
	Paul Moore <paul@paul-moore.com>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Stefan Berger <stefanb@linux.ibm.com>,
	linux-doc@vger.kernel.org,
	linux-efi@vger.kernel.org,
	linux-hardening@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	x86@kernel.org
Subject: [PATCH RFC v4 10/10] tpm: vtpm_proxy: Register tpm0 synchronously in vtpm_module_init()
Date: Thu, 24 Dec 2026 14:25:00 +0200
Message-ID: <20261224122500.2024904-11-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261224122500.2024904-1-jarkko@kernel.org>
References: <20261224122500.2024904-1-jarkko@kernel.org>
X-Mailing-List: linux-efi@vger.kernel.org
List-Id: <linux-efi.vger.kernel.org>
List-Post: <mailto:linux-efi@vger.kernel.org>
List-Help: <mailto:linux-efi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-efi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-efi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-efi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Queuing proxy_dev->work from vtpm_module_init() would allow ima_init()
to call tpm_default_chip() before tpm_chip_register() finishes.

Copy the statically linked 64-bit ELF executable from table->data to
/vtpm on ramfs. Start the TPM 2.0 emulator with the file descriptor
from vtpm_proxy_create_device() as fd 0. Call tpm_chip_register()
synchronously.

Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
---
 Documentation/admin-guide/efi-stub.rst |  29 ++++-
 drivers/char/tpm/Kconfig               |  14 +++
 drivers/char/tpm/tpm_vtpm_proxy.c      | 154 ++++++++++++++++++++++++-
 3 files changed, 193 insertions(+), 4 deletions(-)

diff --git a/Documentation/admin-guide/efi-stub.rst b/Documentation/admin-guide/efi-stub.rst
index f8e7407698bd..5208bf3c088c 100644
--- a/Documentation/admin-guide/efi-stub.rst
+++ b/Documentation/admin-guide/efi-stub.rst
@@ -51,9 +51,7 @@ The "initrd=" option
 --------------------
 
 Like most boot loaders, the EFI stub allows the user to specify
-multiple initrd files using the "initrd=" option. This is the only EFI
-stub-specific command line parameter, everything else is passed to the
-kernel when it boots.
+multiple initrd files using the "initrd=" option.
 
 The path to the initrd file must be an absolute path from the
 beginning of the ESP, relative path names do not work. Also, the path
@@ -83,6 +81,31 @@ is passed to bzImage.efi.
    It is also possible to provide an initrd using a Linux-specific UEFI
    protocol at boot time. See :ref:`pe-coff-entry-point` for details.
 
+The "vtpm_proxy_elf=" option
+----------------------------
+
+On x86-64, a test kernel built with ``CONFIG_TCG_VTPM_PROXY_EFI=y`` can
+start a TPM 2.0 emulator before IMA looks up the default TPM. Boot the
+kernel through its EFI PE entry point with Secure Boot disabled and no
+other TPM. For example::
+
+    fs0:\> bzImage.efi vtpm_proxy_elf=\EFI\Linux\vtpm
+
+Supply one absolute ASCII path on the same volume as the kernel. The
+emulator must be a statically linked 64-bit ELF executable for x86-64
+no larger than 16 MiB. It runs with a private ramfs root and receives
+the read/write vTPM proxy server file descriptor as fd 0. It must handle
+SetLocality and TPM 2.0 commands without opening ``/dev/vtpmx``. No
+initramfs is required.
+
+Use a trusted emulator and boot volume. IMA cannot measure the emulator
+before it starts. Its PCRs do not reflect firmware measurements. Check
+that the emulator registered as ``tpm0`` before using the IMA results.
+
+The EFI stub stops the boot if it cannot load the file. If the kernel
+cannot execute the emulator or register the TPM within ten seconds,
+boot continues without the emulator.
+
 The "dtb=" option
 -----------------
 
diff --git a/drivers/char/tpm/Kconfig b/drivers/char/tpm/Kconfig
index 35aff3003a32..cdbd4ab8f1ae 100644
--- a/drivers/char/tpm/Kconfig
+++ b/drivers/char/tpm/Kconfig
@@ -237,6 +237,20 @@ config TCG_VTPM_PROXY
 	  /dev/vtpmX and a server-side file descriptor on which the vTPM
 	  can receive commands.
 
+config TCG_VTPM_PROXY_EFI
+	bool "Start a vTPM emulator from the EFI System Partition for testing"
+	depends on TCG_VTPM_PROXY=y && X86_64 && EFI_STUB && DEBUG_KERNEL
+	depends on BINFMT_ELF && !STATIC_USERMODEHELPER
+	help
+	  Use vtpm_proxy_elf= to specify the path to a TPM 2.0 emulator on
+	  the kernel's EFI volume. Supply a statically linked 64-bit ELF
+	  executable for x86-64. The emulator inherits the server file
+	  descriptor as fd 0 and starts before IMA initializes.
+
+	  Use only on test systems with a trusted boot volume and Secure
+	  Boot disabled. The emulator controls the TPM responses and is
+	  not measured by IMA. If unsure, say N.
+
 config TCG_FTPM_TEE
 	tristate "TEE based fTPM Interface"
 	depends on TEE && OPTEE
diff --git a/drivers/char/tpm/tpm_vtpm_proxy.c b/drivers/char/tpm/tpm_vtpm_proxy.c
index fddc79e917fb..b4515d11f217 100644
--- a/drivers/char/tpm/tpm_vtpm_proxy.c
+++ b/drivers/char/tpm/tpm_vtpm_proxy.c
@@ -21,6 +21,12 @@
 #include <linux/anon_inodes.h>
 #include <linux/poll.h>
 #include <linux/compat.h>
+#include <linux/efi.h>
+#include <linux/fs_struct.h>
+#include <linux/init_syscalls.h>
+#include <linux/major.h>
+#include <linux/mount.h>
+#include <linux/umh.h>
 
 #include "tpm.h"
 
@@ -612,6 +618,132 @@ static struct miscdevice vtpmx_miscdev = {
 	.fops = &vtpmx_fops,
 };
 
+#ifdef CONFIG_TCG_VTPM_PROXY_EFI
+struct vtpm_proxy_helper {
+	struct file *server;
+	struct pid *pid;
+	struct delayed_work timeout;
+};
+
+static int __init vtpm_proxy_prepare_root(const char *path)
+{
+	const struct linux_efi_vtpm *table = __va(efi_vtpm.base);
+	struct file_system_type *type;
+	struct path root;
+	struct file *file;
+	loff_t pos = 0;
+	ssize_t len;
+	int rc;
+
+	type = get_fs_type("ramfs");
+	if (!type)
+		return -ENODEV;
+	root.mnt = vfs_kern_mount(type, SB_KERNMOUNT, "ramfs", NULL);
+	put_filesystem(type);
+	if (IS_ERR(root.mnt))
+		return PTR_ERR(root.mnt);
+	root.dentry = root.mnt->mnt_root;
+	set_fs_root(current->fs, &root);
+	set_fs_pwd(current->fs, &root);
+	mntput(root.mnt);
+
+	rc = init_mkdir("/dev", 0755);
+	if (rc)
+		return rc;
+	rc = init_mknod("/dev/null", S_IFCHR | 0666,
+			new_encode_dev(MKDEV(MEM_MAJOR, 3)));
+	if (rc)
+		return rc;
+
+	file = filp_open(path, O_WRONLY | O_CREAT | O_EXCL, 0500);
+	if (IS_ERR(file))
+		return PTR_ERR(file);
+	len = kernel_write(file, table->data, efi_vtpm.size, &pos);
+	/* Drop write access before kernel_execve() opens the executable. */
+	__fput_sync(file);
+	if (len < 0)
+		return len;
+	return len == efi_vtpm.size ? 0 : -EIO;
+}
+
+static int __init vtpm_proxy_init_helper(struct subprocess_info *info,
+					 struct cred *cred)
+{
+	struct vtpm_proxy_new_dev dev = { .flags = VTPM_PROXY_FLAG_TPM2 };
+	struct vtpm_proxy_helper *helper = info->data;
+	struct file *file;
+	int rc;
+
+	rc = vtpm_proxy_prepare_root(info->path);
+	if (rc)
+		return rc;
+
+	file = vtpm_proxy_create_device(&dev);
+	if (IS_ERR(file))
+		return PTR_ERR(file);
+	if (dev.fd || dev.tpm_num) {
+		put_unused_fd(dev.fd);
+		fput(file);
+		return -EBUSY;
+	}
+
+	/* Pin the proxy until registration finishes even if the helper exits. */
+	helper->server = get_file(file);
+	fd_install(dev.fd, file);
+	cred->cap_bset = CAP_EMPTY_SET;
+	cred->cap_inheritable = CAP_EMPTY_SET;
+	helper->pid = get_task_pid(current, PIDTYPE_PID);
+	return 0;
+}
+
+static void __init vtpm_proxy_timeout(struct work_struct *work)
+{
+	struct vtpm_proxy_helper *helper = container_of(to_delayed_work(work),
+						       struct vtpm_proxy_helper, timeout);
+
+	vtpm_proxy_fops_undo_open(helper->server->private_data);
+}
+
+static int __init vtpm_proxy_register_efi_chip(struct vtpm_proxy_helper *helper)
+{
+	struct proxy_dev *proxy_dev = helper->server->private_data;
+	struct tpm_chip *chip = proxy_dev->chip;
+	bool timed_out;
+	int rc;
+
+	INIT_DELAYED_WORK_ONSTACK(&helper->timeout, vtpm_proxy_timeout);
+	schedule_delayed_work(&helper->timeout, 10 * HZ);
+	rc = tpm_chip_register(chip);
+	timed_out = !cancel_delayed_work_sync(&helper->timeout);
+	destroy_delayed_work_on_stack(&helper->timeout);
+	if (!rc && !timed_out && chip->nr_allocated_banks) {
+		set_bit(STATE_REGISTERED_FLAG, &proxy_dev->state);
+		dev_info(&chip->dev, "Registered EFI vTPM emulator\n");
+		return 0;
+	}
+
+	vtpm_proxy_fops_undo_open(proxy_dev);
+	if (!rc)
+		tpm_chip_unregister(chip);
+	kill_pid(helper->pid, SIGKILL, 1);
+	if (timed_out)
+		return -ETIMEDOUT;
+	return rc ?: -ENODEV;
+}
+
+static int __init vtpm_proxy_start_helper(struct vtpm_proxy_helper *helper)
+{
+	static char *argv[] __initdata = { "/vtpm", NULL };
+	struct subprocess_info *info;
+
+	info = call_usermodehelper_setup(argv[0], argv, NULL, GFP_KERNEL,
+					 vtpm_proxy_init_helper, NULL, helper);
+	if (!info)
+		return -ENOMEM;
+	return call_usermodehelper_exec(info, UMH_WAIT_EXEC);
+}
+#endif
+
 static int __init vtpm_module_init(void)
 {
 	int rc;
@@ -619,7 +751,8 @@ static int __init vtpm_module_init(void)
 	workqueue = create_workqueue("tpm-vtpm");
 	if (!workqueue) {
 		pr_err("couldn't create workqueue\n");
-		return -ENOMEM;
+		rc = -ENOMEM;
+		goto out;
 	}
 
 	rc = misc_register(&vtpmx_miscdev);
@@ -627,6 +760,25 @@ static int __init vtpm_module_init(void)
 		pr_err("couldn't create vtpmx device\n");
 		destroy_workqueue(workqueue);
 	}
+out:
+#ifdef CONFIG_TCG_VTPM_PROXY_EFI
+	if (efi_vtpm.size) {
+		struct linux_efi_vtpm *table = __va(efi_vtpm.base);
+		size_t len = PAGE_ALIGN(struct_size(table, data, efi_vtpm.size));
+		struct vtpm_proxy_helper helper = {};
+		int err = rc ?: vtpm_proxy_start_helper(&helper);
+
+		/* UMH_WAIT_EXEC has finished copying the executable to ramfs. */
+		free_reserved_area(table, (void *)table + len, -1, "vTPM");
+		if (!err)
+			err = vtpm_proxy_register_efi_chip(&helper);
+		if (err)
+			pr_err("Cannot start EFI vTPM emulator: %d\n", err);
+		if (helper.server)
+			fput(helper.server);
+		put_pid(helper.pid);
+	}
+#endif
 
 	return rc;
 }
-- 
2.47.3

