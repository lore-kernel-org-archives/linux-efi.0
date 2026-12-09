Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796858161;
	b=hw0mYo4MxKqeGBbOC4VLDxi4rlOz0J8nAGZPUg1ztSGsx9PgNbFM1+fx5hAB909eYln7
	 hKwnhuGNe8/MDUpwAPagk/0YY/PrJpp9gp/xhmMOnQ6bdY472H5Q6muVcnxPgpLY80hQe
	 FB/tclWBgzBQGQ/5j7ChofEoXiQpgkUpPge98293oNxZHDHegR9T0BJj7jzU35GptSikc
	 WUHWlPIOwH2fb6Lj1+kehyDdUHUHe4hxLRZEA8yU3hsUrCVD/ZCo3dbsFEKHcyAH+klU2
	 03XhobrH20ugMxMS8/PNt/aIQzwSHsDkaOkNdpvukQtl+yD2EatJuR5S84vITfZ95bQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796858161;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=nLLXzf6U6iq6yE0451VNHbxVNSL3q4u/FUpdqGS5Z6k=;
	b=2gBhhFzayWQjd/1iIOmG1oPvF3PFPBf85LR8Jxy27DJw+qGSokKHgMfbpE+3daZ++U7q
	 u8XY7qTov1RURedChgkPCQJvieZifhQaBpmFk1EMBX1aNsgBikAbxDquISOj4RIUHJXFA
	 zhHVARCvYTEdeALzIFQYoUYARHgjXk2VMLuR5E3e1gqyQZoqIG62yEic0lGLVFgtc5yAa
	 +vrdTUt7VZxVXXv6RUui17srceDIBEPV0RzAM7sybZaD57cFFje1vyKH0F8/fnOvDnul7
	 xZoDCTfRgFDD4h+aQdjBgPE+ey0MdkHQPhardn3Zb7FlA76zpFK+rYhN0jiRExQanfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=arpVmfv+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DBC2606A31A
	for <linux-efi@vger.kernel.org>; Wed,  9 Dec 2026 23:16:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=arpVmfv+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6FE1B1F0092B;
	Wed,  9 Dec 2026 23:16:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796858161;
	bh=nLLXzf6U6iq6yE0451VNHbxVNSL3q4u/FUpdqGS5Z6k=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=arpVmfv+QE64mcRjgJwFd5NKzBWlWuV8t7jnzc0zZ6a9GgJWo5xVRI6wUQMm0tgcM
	 7g1E/TvbUNIhjzSuAahbGYcsM7vjWgG8pZAf2REsIAj45SC4khOyvfBr7vP/YjzIEZ
	 pTV4o7AC+ufxJNnTOfqnSlkUHhwZvu+4kcguN8ENPOGsw20rXraSCwD0sy+g03k6W5
	 l0VTRRhw+Z1G09j094q3oahP1mlb04470/Go0TdSg+q95caZ0mVjZqjnI7TS0+gkeq
	 gZEYHOEceBJ5jeK1FchOIIqgmLXnPJpwNa1Jo+0kPvJAkrMSxNEDtnQtwoq9bVSVGe
	 HXU+dVDw2XpEw==
Message-ID: <sashiko-outbox-259860@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 3/3] video: aperture: hand off EFI earlycon on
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
In-Reply-To: <20261210-efi-earlycon-v2-3-9d66cd4e5d4e@yandex-team.ru>
References: <20261210-efi-earlycon-v2-0-9d66cd4e5d4e@yandex-team.ru>
 <20261210-efi-earlycon-v2-3-9d66cd4e5d4e@yandex-team.ru>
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
Date: Wed, 09 Dec 2026 23:15:59 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] efi: earlycon: CONFIG_EFI_EARLYCON does not select
  APERTURE_HELPERS
- [Medium] video: aperture helpers unconditionally unregister EFI
  earlycon
- [Medium] video: devm_aperture_acquire_for_platform_device() drops
  earlycon on defer
--

commit 47f8be1a3372f6c828f6bf651b0eddf2ae6f9e68
Author: Mikhail Rudenko <xyzzy@yandex-team.ru>

video: aperture: hand off EFI earlycon on aperture ackquisition

This commit adds an opt-in handoff option to the EFI earlycon so that,
when used with keep_bootcon, the early console is unregistered once a
graphics driver acquires a framebuffer aperture or removes conflicting
devices.

> diff --git a/drivers/firmware/efi/earlycon.c b/drivers/firmware/efi/early=
con.c
> index 590578f149a6c..77c8acc2d68e8 100644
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

[Severity: High]
Should CONFIG_EFI_EARLYCON select APERTURE_HELPERS so
efi_earlycon_unregister() is called when no firmware framebuffer driver
is built?

All calls to efi_earlycon_unregister() live in drivers/video/aperture.c,
which is only compiled under CONFIG_APERTURE_HELPERS.  Native DRM, fbdev,
and VFIO drivers do not select it, so without a firmware framebuffer
driver or VGA_CONSOLE the aperture helpers compile to empty stubs.

When that happens, earlycon=3Defifb,handoff silently leaves EFI earlycon
writing to the firmware framebuffer after a native GPU driver reprograms
VRAM.  Adding "select APERTURE_HELPERS if (DRM || FB || VFIO_PCI_CORE)"
to config EFI_EARLYCON, matching CONFIG_VGA_CONSOLE, avoids this.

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
Can calling efi_earlycon_unregister() here permanently drop EFI earlycon
if the caller's probe defers or fails?

devm_aperture_acquire() registers devm_aperture_acquire_release() to roll
back aperture ownership on probe failure, but efi_earlycon_unregister()
cannot be undone.  For example, simplefb_probe() acquires the aperture
before simplefb_clocks_get(), which can return -EPROBE_DEFER.

If probe defers or fails, no graphics driver owns the display while EFI
earlycon is already gone, silently dropping subsequent boot and error
logs.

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
Does calling efi_earlycon_unregister() unconditionally tear down EFI
earlycon when an unrelated secondary GPU probes?

Unlike sysfb_disable(&pdev->dev) and aperture_detach_devices(),
efi_earlycon_unregister() runs without checking whether pdev owns the EFI
framebuffer or whether any BAR overlaps fb_base.  The non-PCI helpers
above likewise ignore their base and size arguments.

On a multi-GPU system, probing a secondary PCI graphics driver will
prematurely unregister EFI earlycon and drop boot console output before
the primary display driver takes over.

Passing the claimed range or device to efi_earlycon_unregister() and
checking overlap with the EFI framebuffer would restrict handoff to
conflicting apertures.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-efi-earlyc=
on-v2-0-9d66cd4e5d4e@yandex-team.ru?part=3D3
