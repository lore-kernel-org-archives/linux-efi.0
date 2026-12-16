Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439234;
	b=gEO89kYaAVvkWgSGl+/YKZp2/LLUZMs2bHcz7ZHA2E2yeagh7Epvy+IRFA3+2mFn6elH
	 r0i3pEbu+OGvBp65Sanvlz1sHdqcJIsAmHqFhzxm0TaC5mNgIB54wKe9N+ysW+VBUmK09
	 AtGHuRVIe+SX2MEyx9qS3Zvd1ckJwcmPNh1R1PW/XzSXOp1wypitXtstIp2/+KtyDVvun
	 ueXvREFQC66f2TG4eRVsmtfBUV9VT4XMNt2J0zDwGF7kUh+IIsIGpeRb32rLz08qE7dDp
	 oGE5X40/fFuu0QfbO3TYiY3FzI1cUNwDrTQyHs7qpbY+sZMt+AByHXZa2d+iUX8iWqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439234;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=7shhASbvXBNYbq4Lcx/3tARgL4gB//Zb4P1Ns+2HIc4=;
	b=tu0+7Hx06CaKgyE/NjxBggbr2y5Tl7bzLNPI6x+Vl+Ioe50W2i/3CWifG085RTPYePlG
	 Mp/UwBEBmMY+ih0B7e2clD5dm2Aq7vJBNzvuZyqdhj4N5iN+M27WxD6HJQDuqQGXfQ8q2
	 q203FV+i5YeboUQKrr2Gwj7P5YudtljUjXwTF3/1WZNcf7pFW+M1KdjWHKHI2CE5DUqW4
	 WWkbiBCR/U9bnJJPLUhlSxsin0LaLn/CNbCyERhVvMPGyZpx6dmri4eodwKeI9kWJWdeq
	 N5vfkVCUsJsP3tGm6ljmNCxTalva6WN6ILKI5aODzr3wTGQJx22ll0x/NsIqT2518lQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="VNpLF/eP";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99A74606A33A
	for <linux-efi@vger.kernel.org>; Wed, 16 Dec 2026 16:40:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VNpLF/eP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 67EFE1F01566;
	Wed, 16 Dec 2026 16:40:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797439234;
	bh=7shhASbvXBNYbq4Lcx/3tARgL4gB//Zb4P1Ns+2HIc4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=VNpLF/ePJljCbp7qhbXoOhH9RMJbmIeMm0ZeEeMkwj3MY0PbSrZsSNFwD8bfpFVa/
	 XXJxjfZDnTGC2pkfx1g8GN0vhYfiywtlAidUG8cAf37hojaieZp2gp26CoLba4bO3a
	 Td8sVSHJkFFRtluHAW+nw4+6j1ctZA+1IrMCDNOJ0ywZd5J/LeWWLw0uGyBXRUIXpg
	 ZLrSl6mx88fTtykhwcdRepCDXoYWItP42C7F6nIAU3SXP+uilJ0sV/jNC80HB8uQF4
	 f7bvFLumWcQYi/ZMqT2iIOa8HfKnO4bQ/S1xoHtkd6VwLnp6jAX9BASHLbd4v7xSU0
	 +LM2t876uq5Lw==
Message-ID: <sashiko-outbox-273497@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 4/4] video: aperture: hand off EFI earlycon on
 aperture acquisition
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mikhail Rudenko" <xyzzy@yandex-team.ru>, "Ard Biesheuvel" <ardb@kernel.org>, "Ilias
 Apalodimas" <ilias.apalodimas@linaro.org>, "Thomas Zimmermann" <tzimmermann@suse.de>, "Javier
 Martinez Canillas" <javierm@redhat.com>, "Maarten Lankhorst" <maarten.lankhorst@linux.intel.com>, "Maxime
 Ripard" <mripard@kernel.org>, "David Airlie" <airlied@gmail.com>, "Simona
 Vetter" <simona@ffwll.ch>, "Peter Jones" <pjones@redhat.com>, "Helge Deller" <deller@gmx.de>, "Hans
 de Goede" <hansg@kernel.org>, "Jonathan Corbet" <corbet@lwn.net>, "Shuah
 Khan" <skhan@linuxfoundation.org>, "Randy Dunlap" <rdunlap@infradead.org>
Cc: linux-efi@vger.kernel.org, dri-devel@lists.freedesktop.org
In-Reply-To: <20261216-efi-earlycon-v5-4-f6be4b2914b0@yandex-team.ru>
References: <20261216-efi-earlycon-v5-0-f6be4b2914b0@yandex-team.ru>
 <20261216-efi-earlycon-v5-4-f6be4b2914b0@yandex-team.ru>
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
Date: Wed, 16 Dec 2026 16:40:33 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] video: aperture: efi_earlycon_unregister() ignores device and
  range overlap
- [Low] efi: earlycon: TOCTOU race and repeated lock in
  efi_earlycon_unregister()
- [Low] efi: earlycon: APERTURE_HELPERS select omits PCI sysfs BAR
  resize
--

commit f4af63309426138f1e9ab26e844aff3df54170ee
Author: Mikhail Rudenko <xyzzy@yandex-team.ru>

video: aperture: hand off EFI earlycon on aperture acquisition

This patch adds an opt-in "handoff" option to earlycon=3Defifb so that EFI
earlycon is unregistered when a graphics driver acquires an aperture or
removes conflicting devices.

> diff --git a/drivers/firmware/efi/Kconfig b/drivers/firmware/efi/Kconfig
> index 29e0729299f5b..3dcfcd64b1f32 100644
> --- a/drivers/firmware/efi/Kconfig
> +++ b/drivers/firmware/efi/Kconfig
> @@ -219,6 +219,7 @@ config EFI_DISABLE_PCI_DMA
>  config EFI_EARLYCON
>  	def_bool y
>  	depends on SERIAL_EARLYCON && !ARM
> +	select APERTURE_HELPERS if (DRM || FB || VFIO_PCI_CORE)
>  	select FONT_SUPPORT
>  	select ARCH_USE_MEMREMAP_PROT

[Severity: Low]
Does this select condition miss PCI sysfs BAR resizing when DRM, FB, and
VFIO_PCI_CORE are all disabled?

__resource_resize_store() in drivers/pci/pci-sysfs.c calls
aperture_remove_conflicting_pci_devices() before clearing PCI_COMMAND_MEMORY
and relocating a VGA BAR.  Without CONFIG_APERTURE_HELPERS, that helper is a
no-op stub, leaving EFI earlycon writing to the stale efi_fb mapping.

Including (PCI && SYSFS) in the select condition would close that gap.

> diff --git a/drivers/firmware/efi/earlycon.c b/drivers/firmware/efi/early=
con.c
> index 4ff21ee4a0526..1ec2bfd42bf05 100644
> --- a/drivers/firmware/efi/earlycon.c
> +++ b/drivers/firmware/efi/earlycon.c
> @@ -14,15 +14,25 @@
> =20
>  #include <asm/early_ioremap.h>
> =20
> -static const struct console *earlycon_console __initdata;
> +static struct console *earlycon_console;
>  static const struct font_desc *font;
>  static u16 cur_line_y, max_line_y;
>  static u32 efi_x_array[1024];
>  static u32 efi_x, efi_y;
>  static u64 fb_base;
>  static bool fb_wb;
> +static bool fb_handoff;
>  static void *efi_fb;
> =20
> +void efi_earlycon_unregister(void)
> +{
> +	if (!earlycon_console || !fb_handoff)
> +		return;
> +
> +	if (console_is_registered(earlycon_console))
> +		unregister_console(earlycon_console);
> +}

[Severity: Low]
Is there a TOCTOU race here between console_is_registered() and
unregister_console()?

console_is_registered() drops console_list_lock() before unregister_console=
()
reacquires it.  Two concurrent callers (such as parallel GPU probes) can bo=
th
enter unregister_console(), causing the loser to log a duplicate "disabled"
message and update console flags before returning -ENODEV.

Also, because earlycon_console is never cleared, every later aperture call
keeps taking the global console_list_lock().  Serializing under a local mut=
ex
with a handoff-completed flag set after unregister_console() returns would
avoid both.

[ ... ]

> diff --git a/drivers/video/aperture.c b/drivers/video/aperture.c
> index 2b5a1e666e9b2..249b037562103 100644
> --- a/drivers/video/aperture.c
> +++ b/drivers/video/aperture.c

[ ... ]

> @@ -240,7 +241,13 @@ int devm_aperture_acquire_for_platform_device(struct=
 platform_device *pdev,
>  					      resource_size_t base,
>  					      resource_size_t size)
>  {
> -	return devm_aperture_acquire(&pdev->dev, base, size, aperture_detach_pl=
atform_device);
> +	int ret;
> +
> +	ret =3D devm_aperture_acquire(&pdev->dev, base, size, aperture_detach_p=
latform_device);
> +	if (!ret)
> +		efi_earlycon_unregister();
> +
> +	return ret;
>  }
>  EXPORT_SYMBOL(devm_aperture_acquire_for_platform_device);
> =20
> @@ -284,6 +291,8 @@ static void aperture_detach_devices(resource_size_t b=
ase, resource_size_t size)
>  int aperture_remove_conflicting_devices(resource_size_t base, resource_s=
ize_t size,
>  					const char *name)
>  {
> +	efi_earlycon_unregister();
> +
>  	/*
>  	 * If a driver asked to unregister a platform device registered by
>  	 * sysfb, then can be assumed that this is a driver for a display
> @@ -349,6 +358,8 @@ int aperture_remove_conflicting_pci_devices(struct pc=
i_dev *pdev, const char *na
>  	resource_size_t base, size;
>  	int bar, ret =3D 0;
> =20
> +	efi_earlycon_unregister();
> +
>  	sysfb_disable(&pdev->dev);

[Severity: Medium]
Can these unconditional efi_earlycon_unregister() calls drop EFI earlycon
when an unrelated device or disjoint framebuffer range is probed?

Unlike sysfb_disable(&pdev->dev) and aperture_detach_devices(base, size), a=
ll
three call sites ignore device ownership and address overlap.  On a multi-G=
PU
system with earlycon=3Defifb,handoff keep_bootcon, binding a secondary GPU =
to
vfio-pci (via vfio_pci_vga_init()) drops earlycon with no replacement conso=
le.

Passing the aperture range to check overlap with fb_base and
screen_info.lfb_size (and matching per PCI memory BAR or sysfb_parent_dev(s=
i)
for PCI devices) would restrict handoff to conflicting apertures.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-efi-earlyc=
on-v5-0-f6be4b2914b0@yandex-team.ru?part=3D4
