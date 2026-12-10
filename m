Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796925586;
	b=sK9tMLGvWgtXDRIvUHlx1DPxSZMD0B/1nN56VAbSJWpp2MG5cfMTqc3DlgOQGHsiPaQd
	 rWkbVUiTlHJyUS86t9knkFDwx9n3fln0n1+OA/W2SKmVjLQl/1ueiEJ7Ih7F5qs2EvdUg
	 yx3CMwG3KGa0Nplq0Dzc6/TJi6C690DIumzVBBNMd8qr5eAJZ1oIDf7L+K4KaOSdjWrwz
	 zcXrAY4tK0k7TsI67TDKg100l0ZhKDTwd5DU5/vCWChUx7gEMTrm7V8ZEAAvqgUNkUN/r
	 qr+5+9sbOoOzLVoKsCEfYDipgqfgqbNx08+8w3AaEUOfX/vKEucfiWfJLwfkF5leciA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796925586;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=xiI4ugP06/09Kkex7b9iaa39rE9+YYEV+g7GpM5wbYI=;
	b=YzXrmY2p7smjUE+efLk0A/V0j8cLbcwMK6mlZz7dfFMs1cGNpfh8ZPSUeMI+k0BF6ozu
	 VTFQiErY49WvaAKDS9rKbl3vW2sRGpCo9NihfAau+4Tjm409j66P8Y2f8efdE8utyZZia
	 qDgtpfWF4inkswm7zETjESPhTMkHiolrD7gRTZeLP3ib8i/g1uQMvH/e3xue2fbb3/TwU
	 pjoW3ajE0U2O0P2E/q4DAbhFmWeBQQhKijJuJXf/QjGm8eTYVq5FwLyN4eUlMES60EEC0
	 x6L9ParjVUmVzpA1d6kDCIyrZqqXKVnYzVGMZQ2tLVNQTrjseWYBGdI0yNJFXbzd8SA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eyR1EZCC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD3AC60A5BD1
	for <linux-efi@vger.kernel.org>; Thu, 10 Dec 2026 17:59:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eyR1EZCC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A4A401F00A07;
	Thu, 10 Dec 2026 17:59:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796925586;
	bh=xiI4ugP06/09Kkex7b9iaa39rE9+YYEV+g7GpM5wbYI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=eyR1EZCCfZsi6W0rPFLOxmaOBWe2S73ZfJfsabcSGQTpe71UGKnUikSrwd+JnAhpo
	 4c/rklc6jF1ZYLFRrI0pvzCu5dg5qHOTD4uZbqSvV7SZuxX5YjS+DmNXgMqPAANpVv
	 5Iwh8b4qqULWg9qgpzMab9yc9ES0UjuW0h2R7BnliaCAqUze3AQANpdTut3g25zXIY
	 ZzJLhK4ZUAfDq+U+gBg6Smlebph5GjzIGX1tUCLnMB/LtZ0EfIaME0lE37kPyeWuHT
	 WIzJ/BtekNCDQrFb9Qr+mh2ZFCAx2iHjPNV0H3E/kKKM/Ts4P7Nn5gyDGmiv0pu3nL
	 y0zC8BPRSkzcw==
Message-ID: <sashiko-outbox-261800@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 3/3] video: aperture: hand off EFI earlycon on
 aperture ackquisition
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mikhail Rudenko" <xyzzy@yandex-team.ru>, "Ard Biesheuvel" <ardb@kernel.org>, "Ilias
 Apalodimas" <ilias.apalodimas@linaro.org>, "Thomas Zimmermann" <tzimmermann@suse.de>, "Javier
 Martinez Canillas" <javierm@redhat.com>, "Maarten Lankhorst" <maarten.lankhorst@linux.intel.com>, "Maxime
 Ripard" <mripard@kernel.org>, "David Airlie" <airlied@gmail.com>, "Simona
 Vetter" <simona@ffwll.ch>, "Peter Jones" <pjones@redhat.com>, "Helge Deller" <deller@gmx.de>, "Hans
 de Goede" <hansg@kernel.org>, "Jonathan Corbet" <corbet@lwn.net>, "Shuah
 Khan" <skhan@linuxfoundation.org>, "Randy Dunlap" <rdunlap@infradead.org>
Cc: linux-efi@vger.kernel.org, dri-devel@lists.freedesktop.org
In-Reply-To: <20261210-efi-earlycon-v3-3-126a3425417c@yandex-team.ru>
References: <20261210-efi-earlycon-v3-0-126a3425417c@yandex-team.ru>
 <20261210-efi-earlycon-v3-3-126a3425417c@yandex-team.ru>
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
Date: Thu, 10 Dec 2026 17:59:45 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] video: aperture helpers unconditionally unregister EFI
  earlycon
- [Medium] video: devm_aperture_acquire_for_platform_device() drops
  earlycon on defer
- [Low] efi: earlycon: TOCTOU race and repeated lock in
  efi_earlycon_unregister()
- [Low] efi: earlycon: APERTURE_HELPERS select omits PCI and MFD callers
--

commit 8eb03b914aa52d6f6d8ebe6baf4cb7f38a92c43c
Author: Mikhail Rudenko <xyzzy@yandex-team.ru>

video: aperture: hand off EFI earlycon on aperture ackquisition

This commit adds an opt-in 'handoff' option to earlycon=3Defifb and calls
efi_earlycon_unregister() from the video aperture helpers so EFI earlycon
is unregistered when a graphics driver acquires or removes a conflicting
aperture.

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
Does gating APERTURE_HELPERS on (DRM || FB || VFIO_PCI_CORE) miss callers
that do not depend on those options?

When all three are disabled, aperture_remove_conflicting_pci_devices() and
aperture_remove_conflicting_devices() compile to no-op stubs in
include/linux/aperture.h.  Writing to resourceN_resize on a VGA PCI device
in __resource_resize_store() then clears PCI_COMMAND_MEMORY and resizes or
relocates the BAR without unregistering EFI earlycon, leaving
efi_earlycon_write() writing to a disabled or relocated MMIO range.
ls2k_bmc_probe() under MFD_LS2K_BMC_CORE is similarly omitted.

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
Can concurrent calls to efi_earlycon_unregister() race between
console_is_registered() and unregister_console()?

console_is_registered() drops console_list_lock() before returning, so two
concurrent aperture callers (for example during asynchronous driver probe)
can both pass the check and enter unregister_console().  Because
unregister_console_locked() logs the "disabled" message and updates
console flags before checking console_is_registered_locked(), the racing
caller emits a duplicate log message and performs a redundant
console_srcu_write_flags() write.

In addition, earlycon_console and fb_handoff are never cleared once
handoff completes, so every later aperture helper call keeps acquiring the
global console_list_lock().  Guarding handoff with a completion flag under
a lock (so racing callers still wait for unregistration to finish) avoids
both issues.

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

[Severity: Medium]
Does calling efi_earlycon_unregister() inside
devm_aperture_acquire_for_platform_device() permanently drop EFI earlycon
if the driver later defers or fails probe?

devm_aperture_acquire() registers a devm action that rolls back aperture
ownership on probe failure, but efi_earlycon_unregister() irreversibly
unregisters the console and unmaps efi_fb.  For example, simplefb_probe()
acquires the aperture before calling simplefb_clocks_get(),
simplefb_regulators_get(), and simplefb_attach_genpds(), any of which can
return -EPROBE_DEFER on EFI-booted DT systems.

When probe defers or fails after aperture acquisition, the aperture is
released with no driver bound while EFI earlycon is gone, losing
subsequent boot and error output.  Moving deferrable resource acquisition
ahead of aperture acquisition in simplefb_probe() (matching
simpledrm_device_create()) would avoid this for deferred probes.

[ ... ]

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
> =20
>  	for (bar =3D 0; bar < PCI_STD_NUM_BARS; ++bar) {

[Severity: Medium]
Should efi_earlycon_unregister() check whether the device or aperture
range actually overlaps the EFI framebuffer before unregistering?

Right below this call, sysfb_disable(&pdev->dev) checks whether pdev is
the primary framebuffer parent device and aperture_detach_devices() checks
overlap against each PCI memory BAR, leaving the primary boot display
intact when an unrelated secondary GPU is touched.  Here, all three
aperture helpers call efi_earlycon_unregister() unconditionally without
checking ownership or range overlap.

On a multi-GPU system, probing a secondary GPU or binding a secondary
passthrough VGA device via vfio_pci_vga_init() tears down EFI earlycon
even though the primary EFI framebuffer was not claimed and no replacement
console is created, silently dropping early boot output.  Passing the
(base, size) range into efi_earlycon_unregister() and checking overlap
with the EFI framebuffer (called per memory BAR in
aperture_remove_conflicting_pci_devices()) would restrict handoff to
conflicting apertures.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-efi-earlyc=
on-v3-0-126a3425417c@yandex-team.ru?part=3D3
