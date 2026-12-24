Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798116617;
	b=22xvOUHR0MDgShDxJZRfxFmzNLfY60QlCGw4lrte0x8amXGn5KEyJ9rtfEoqc0+BJxQ2
	 +QoaX3ApzmlkydQpcx7uaWqoiR9wFsrVYmTlBChdY2EE1x+f39RxcegXA5yiyyqFsX5xQ
	 FmXL9OhWSyjkKV9AxRj3vg7YqwE5bXdfDaXjVW0/YfzCGFuSIp1/5W6uJ5vLEOXYr3J6m
	 LJmQnNveDReUZwbBtRDygeFH4YF64n4P3IH1SJzzdaLbE2Gm8TNbgBJheyHpR17yDH1BL
	 LbPUN0uE+LP2Jq4ZfMXLVg8+FtPMrd1QbY0A+ZfToYFpN2w69JqnSs1M7Zz0Tn79qdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798116617;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=TxFRGvUCsEf5tD7L/Hlk3yIBMurHNspWV+ek7YK7psA=;
	b=I2E/beyBkkF0aaD7in9JfqT1P8XA2NJ/cBMCc+twQkpQZSEgSmEuS/EFf2FmIWcYTt5l
	 Bj323SkbYIghgfPgpDRPCiaYQv2K+mYKdVA7TdUA2lK9kwOxCuNGHx0PmJycXgO9EkGzX
	 fjtDIg3cO7TdAdZ1yDt/uREiM1ux55dm7vdnf2cW4z6VEt1z2eVoviBktRNG3eedPLkjf
	 GmpXx5Vjk6XQzpVODkDYr8ASMzf9F/o0X+izzwCxeFlQsuOCAOyQJOVKTaG9Rh3jobtOL
	 TXTEciO/jDG+2CepMiGLFGkNsCMFIcTDPw4wgjpglD6ibqM8s09EqtKcu0F/so7jX4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K91woTIA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0AC4606A31A
	for <linux-efi@vger.kernel.org>; Thu, 24 Dec 2026 12:50:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K91woTIA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CBDF41F000D9;
	Thu, 24 Dec 2026 12:50:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798116617;
	bh=TxFRGvUCsEf5tD7L/Hlk3yIBMurHNspWV+ek7YK7psA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=K91woTIAXrK1dxzua8KawBoAjQyrVYAQJmwBqb1+Y+jmXWkjCErUqUzwRqp+LFp96
	 3sRBIRZIJwEg1ygCwZo7jl7LUZ9B1rkUx7yO9bpinwfNIIrpRQ5yyM/K7bP8zeIEpX
	 VhEftSLEZullOrwiCXtSmR4t6cpqxcBPaiG1urcIi4mn2MnAQruTHZO6J+GxyMnMlX
	 NB48qlYQYnap6U7PgcphJZp2qKVM2wguhRi4uxNa5hRdcPrwJlnft6DgRazbRip5kl
	 H86OZ4Id/GpavwO5rKOjO+SZ2PMvRLje5Vszvcglrjcrv0tJ9F9qIkwtwlBmLD0ROD
	 F3T4UnvLf46Gg==
Message-ID: <sashiko-outbox-287328@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC v4 10/10] tpm: vtpm_proxy: Register tpm0
 synchronously in vtpm_module_init()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jarkko Sakkinen" <jarkko@kernel.org>
Cc: "David Howells" <dhowells@redhat.com>, "Eric Biggers" <ebiggers@kernel.org>, "James
 Bottomley" <James.Bottomley@HansenPartnership.com>, "James Morris" <jmorris@namei.org>, "Jason
 Gunthorpe" <jgg@ziepe.ca>, "Mimi Zohar" <zohar@linux.ibm.com>, "Paul Moore" <paul@paul-moore.com>, "Serge
 E. Hallyn" <serge@hallyn.com>, "Stefan Berger" <stefanb@linux.ibm.com>, linux-efi@vger.kernel.org, x86@kernel.org
In-Reply-To: <20261224122500.2024904-11-jarkko@kernel.org>
References: <20261224122500.2024904-1-jarkko@kernel.org>
 <20261224122500.2024904-11-jarkko@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-efi@vger.kernel.org
List-Id: <linux-efi.vger.kernel.org>
List-Post: <mailto:linux-efi@vger.kernel.org>
List-Help: <mailto:linux-efi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-efi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-efi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-efi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Thu, 24 Dec 2026 12:50:16 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] tpm: vtpm_module_init() defers helper.server fput() past
  init_ima()
- [Low] tpm: vtpm_proxy_prepare_root() creates /dev/null with mode 0644
- [Low] tpm: vtpm_proxy_init_helper() leaves emulator running as UID/GID
  0
- [Low] tpm: vtpm_proxy: vtpm_proxy_prepare_root() sets SB_KERNMOUNT on
  user root
--

commit 84d56681d59f8e1942cb3f366c9f4a04e30f81c8
Author: Jarkko Sakkinen <jarkko@kernel.org>

tpm: vtpm_proxy: Register tpm0 synchronously in vtpm_module_init()

This commit adds CONFIG_TCG_VTPM_PROXY_EFI support to launch a statically
linked TPM 2.0 emulator from the EFI table in a private ramfs root and
register tpm0 synchronously during vtpm_module_init() before IMA runs.

> diff --git a/drivers/char/tpm/tpm_vtpm_proxy.c b/drivers/char/tpm/tpm_vtp=
m_proxy.c
> index fddc79e917fb9..b4515d11f217e 100644
> --- a/drivers/char/tpm/tpm_vtpm_proxy.c
> +++ b/drivers/char/tpm/tpm_vtpm_proxy.c

[ ... ]

> @@ -612,6 +618,132 @@ static struct miscdevice vtpmx_miscdev =3D {
>  	.fops =3D &vtpmx_fops,
>  };
> =20
> +#ifdef CONFIG_TCG_VTPM_PROXY_EFI
> +struct vtpm_proxy_helper {
> +	struct file *server;
> +	struct pid *pid;
> +	struct delayed_work timeout;
> +};
> +
> +static int __init vtpm_proxy_prepare_root(const char *path)
> +{
> +	const struct linux_efi_vtpm *table =3D __va(efi_vtpm.base);
> +	struct file_system_type *type;
> +	struct path root;
> +	struct file *file;
> +	loff_t pos =3D 0;
> +	ssize_t len;
> +	int rc;
> +
> +	type =3D get_fs_type("ramfs");
> +	if (!type)
> +		return -ENODEV;
> +	root.mnt =3D vfs_kern_mount(type, SB_KERNMOUNT, "ramfs", NULL);

[Severity: Low]
Should vfs_kern_mount() take 0 instead of SB_KERNMOUNT here?

Passing SB_KERNMOUNT makes vfs_create_mount() set MNT_INTERNAL on the
mount, which is meant for kernel-internal mounts rather than a userspace
root (compare init_mount_tree()).  With MNT_INTERNAL set, Landlock's
get_path_from_fd() rejects any LANDLOCK_RULE_PATH_BENEATH rule targeting
an fd on this root with -EBADFD, AppArmor's d_namespace_path() skips
unlinked-dentry mediation, and mntput_queue_cleanup() runs cleanup_mnt()
synchronously on the final mntput().

> +	put_filesystem(type);
> +	if (IS_ERR(root.mnt))
> +		return PTR_ERR(root.mnt);
> +	root.dentry =3D root.mnt->mnt_root;
> +	set_fs_root(current->fs, &root);
> +	set_fs_pwd(current->fs, &root);
> +	mntput(root.mnt);
> +
> +	rc =3D init_mkdir("/dev", 0755);
> +	if (rc)
> +		return rc;
> +	rc =3D init_mknod("/dev/null", S_IFCHR | 0666,
> +			new_encode_dev(MKDEV(MEM_MAJOR, 3)));

[Severity: Low]
Does the active umask turn /dev/null into mode 0644 here?

call_usermodehelper_exec_async() sets current->fs->umask =3D 0022 before
calling sub_info->init(), and ramfs sets neither SB_POSIXACL nor
SB_I_NOUMASK, so mode_strip_umask() masks 0666 down to 0644.  An emulator
that drops to a non-root UID would then get -EACCES when opening
/dev/null for writing.  Clearing the umask or calling
init_chmod("/dev/null", 0666) avoids this.

[ ... ]

> +static int __init vtpm_proxy_init_helper(struct subprocess_info *info,
> +					 struct cred *cred)
> +{
> +	struct vtpm_proxy_new_dev dev =3D { .flags =3D VTPM_PROXY_FLAG_TPM2 };
> +	struct vtpm_proxy_helper *helper =3D info->data;
> +	struct file *file;
> +	int rc;
> +
> +	rc =3D vtpm_proxy_prepare_root(info->path);
> +	if (rc)
> +		return rc;
> +
> +	file =3D vtpm_proxy_create_device(&dev);
> +	if (IS_ERR(file))
> +		return PTR_ERR(file);
> +	if (dev.fd || dev.tpm_num) {
> +		put_unused_fd(dev.fd);
> +		fput(file);
> +		return -EBUSY;
> +	}
> +
> +	/* Pin the proxy until registration finishes even if the helper exits. =
*/
> +	helper->server =3D get_file(file);
> +	fd_install(dev.fd, file);
> +	cred->cap_bset =3D CAP_EMPTY_SET;
> +	cred->cap_inheritable =3D CAP_EMPTY_SET;

[Severity: Low]
Does leaving the helper with UID and GID 0 weaken the confinement
intended by clearing cap_bset and cap_inheritable?

call_usermodehelper_exec_async() creates cred via prepare_kernel_cred(),
inheriting UID and GID 0 from init_cred in the initial namespaces.  Even
with CAP_EMPTY_SET, a UID 0 process can still send arbitrary signals such
as SIGKILL to root-owned daemons via cred_ids_allow_signal(), and
authenticate as UID 0 over abstract AF_UNIX sockets via SO_PEERCRED.

[ ... ]

> @@ -627,6 +760,25 @@ static int __init vtpm_module_init(void)
>  		pr_err("couldn't create vtpmx device\n");
>  		destroy_workqueue(workqueue);
>  	}
> +out:
> +#ifdef CONFIG_TCG_VTPM_PROXY_EFI
> +	if (efi_vtpm.size) {
> +		struct linux_efi_vtpm *table =3D __va(efi_vtpm.base);
> +		size_t len =3D PAGE_ALIGN(struct_size(table, data, efi_vtpm.size));
> +		struct vtpm_proxy_helper helper =3D {};
> +		int err =3D rc ?: vtpm_proxy_start_helper(&helper);
> +
> +		/* UMH_WAIT_EXEC has finished copying the executable to ramfs. */
> +		free_reserved_area(table, (void *)table + len, -1, "vTPM");
> +		if (!err)
> +			err =3D vtpm_proxy_register_efi_chip(&helper);
> +		if (err)
> +			pr_err("Cannot start EFI vTPM emulator: %d\n", err);
> +		if (helper.server)
> +			fput(helper.server);

[Severity: Medium]
Can fput(helper.server) defer server teardown past init_ima()?

vtpm_module_init() runs as a built-in device_initcall in PID 1
(kernel_init), which does not have PF_KTHREAD set.  When helper.server
holds the last reference, fput() -> __fput_deferred() queues ____fput()
as TWA_RESUME task_work on PID 1, which does not run before late_initcall
(init_ima()).

If the emulator exits or closes fd 0 before this fput(), delaying
vtpm_proxy_fops_release() leaves a dead tpm0 registered with
STATE_OPENED_FLAG set, so init_ima() stalls on TPM commands until -ETIME.
On failure paths where the helper exits first, tpm_dev_release() ->
idr_remove(&dev_nums_idr, 0) is also deferred past remaining initcalls.
Using __fput_sync(helper.server), matching vtpm_proxy_prepare_root(),
would run teardown before vtpm_module_init() returns.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224122500.2024=
904-1-jarkko@kernel.org?part=3D10
