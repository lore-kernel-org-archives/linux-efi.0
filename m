Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=93.77.172.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797332831;
	b=lx2JEll1V8QBXKaVKszEIYJLqmQxKyAmk0/qoyl78WSA9MypR8jUPcQ8Ge7liN8eHxk/
	 nfynNl3oBeRwHP2WhCsS1obn2/+Rqat8qoNQoEYczVJdcMh5pktMVoC7fjMUEEfel8bpx
	 mYka0uY0ZDoYFVTm26XaeQVMkYqZ3VWKD/DsmGp9PAsok/B1DaZPvYWIst3M6ubOdRdbI
	 GwHKBhtpKzQKmsLRaQ0IoTkbOg1Bf9PnbcSpnknYIN/aye2XF1UlfPtDv1X4KDYS3tpMp
	 raC4RbXAsd9n3q1D5qyuCO3F0Wbdr7aOswtHUm0CItiIuywgCKHYOVHA3MuWUzanrLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797332831;
	h=DMARC-Filter:Received:Received:X-Yandex-Fwd:DKIM-Signature:
	 References:User-agent:From:To:Cc:Subject:Date:In-reply-to:Message-ID:
	 MIME-Version:Content-Type;
	bh=32wNroKOPYYtoqdg3DQEGlMFB6Xlg6WE2OOjVJyPl5s=;
	b=YA05KlYJEDVUUKhgAKxmyxaXmLt0UXuV4JDhq9Be5EABAzyTI0iLAgcfx0vHBrai8MSm
	 gFlvQQ4osjS/kMdW7+vl49lWAAolvVAQMT1/08p9wsNA1pAAtiYcUTrkJ+t7huMwNyOis
	 hL5C4xRlDucK83jqq6lpm0HDSMHlGQAH2fGrFyPgKISU/9HdcbNxIV5MA3SQyWDJ1XkvB
	 sSFaUSBKsNpcV8vjQztZfnzA+1fHJqjGgZehlmWpWBtnwb5dIFUCdw0Tug+49dpbwdJE2
	 0ADAHUb+dox/n3Aii9qVtyyAZ8uSDZJoOOmTYoBRClO+s5uRD6WdmIq0nAve6Hzxt4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yandex-team.ru;
	spf=pass smtp.mailfrom=yandex-team.ru;
	dkim=pass header.d=yandex-team.ru header.i=@yandex-team.ru header.a=rsa-sha256 header.s=default header.b=hfhZEGpw;
	arc=none smtp.remote-ip=93.77.172.5
Received: from forwardcorp2e.mail.yandex.net (forwardcorp2e.mail.yandex.net [93.77.172.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77B67606A33A
	for <linux-efi@vger.kernel.org>; Tue, 15 Dec 2026 11:07:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77B67606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=yandex-team.ru
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yandex-team.ru
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=yandex-team.ru header.i=@yandex-team.ru header.a=rsa-sha256 header.s=default header.b=hfhZEGpw
Received: from mail-nwsmtp-smtp-corp-main-66 (mail-nwsmtp-smtp-corp-main-66.yp-c.yandex.net)
	by forwardcorp2e.mail.yandex.net (postfix) with ESMTPS id 34A5EC07CF;
	Tue, 15 Dec 2026 14:07:04 +0300 (MSK)
Received: from i115078296
	by mail-nwsmtp-smtp-corp-main-66 with ESMTPSA id x6Wk9m1soW20-2FPSQmGY;
	Tue, 15 Dec 2026 14:07:03 +0300
X-Yandex-Fwd: 1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yandex-team.ru;
	s=default; t=1797332823;
	bh=32wNroKOPYYtoqdg3DQEGlMFB6Xlg6WE2OOjVJyPl5s=;
	h=Message-ID:Date:Subject:In-reply-to:Cc:References:To:From;
	b=hfhZEGpwpZ0caFdlu4oNG1bCOIih4/4uWvPxKUxVyV2MHJ8PGXPr3oQLfU04FO4/9
	 utoWr1kVqaGD7RgQ38QyT+qUBMMcMfJ1b90bPLVtzEO6O7/juMUZKkOtZSDMgIelsU
	 wWtThdUuGobxBecAPC7dx23OuMLxxii+vGMGCqfg=
Authentication-Results: mail-nwsmtp-smtp-corp-main-66; dkim=pass header.i=@yandex-team.ru
References: <20261214-efi-earlycon-v4-0-b4b2bb62a6e4@yandex-team.ru>
 <20261214-efi-earlycon-v4-4-b4b2bb62a6e4@yandex-team.ru>
 <sashiko-outbox-268760@kernel.org>
User-agent: mu4e 1.10.9; emacs 31.1
From: Mikhail Rudenko <xyzzy@yandex-team.ru>
To: sashiko-reviews@lists.linux.dev
Cc: Ard Biesheuvel <ardb@kernel.org>, Ilias  Apalodimas
 <ilias.apalodimas@linaro.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 Javier  Martinez Canillas <javierm@redhat.com>, Maarten Lankhorst
 <maarten.lankhorst@linux.intel.com>, Maxime  Ripard <mripard@kernel.org>,
 David Airlie <airlied@gmail.com>, Simona  Vetter <simona@ffwll.ch>, Peter
 Jones <pjones@redhat.com>, Helge Deller <deller@gmx.de>, Hans  de Goede
 <hansg@kernel.org>, Jonathan Corbet <corbet@lwn.net>, Shuah  Khan
 <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>,
 linux-efi@vger.kernel.org, dri-devel@lists.freedesktop.org
Subject: Re: [PATCH v4 4/4] video: aperture: hand off EFI earlycon on
 aperture acquisition
Date: Tue, 15 Dec 2026 13:57:55 +0300
In-reply-to: <sashiko-outbox-268760@kernel.org>
Message-ID: <868q1q950s.fsf@yandex-team.ru>
X-Mailing-List: linux-efi@vger.kernel.org
List-Id: <linux-efi.vger.kernel.org>
List-Post: <mailto:linux-efi@vger.kernel.org>
List-Help: <mailto:linux-efi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-efi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-efi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-efi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain


On 2026-12-14 at 14:47 GMT, sashiko-bot@kernel.org wrote:

> Thank you for your contribution! Sashiko AI review found 4 potential
> issues to consider:
> - [Medium] video: aperture: unconditional efi_earlycon_unregister()
>   drops primary earlycon
> - [Medium] video: devm_aperture_acquire_for_platform_device() drops
>   earlycon on defer
> - [Low] efi: earlycon: APERTURE_HELPERS select omits PCI resize and MFD
>   callers
> - [Low] efi: earlycon: TOCTOU race and repeated lock in
>   efi_earlycon_unregister()
> --
>
> commit 52a01639d0eaaab59f5948c31c4728591d7e32de
> Author: Mikhail Rudenko <xyzzy@yandex-team.ru>
>
> video: aperture: hand off EFI earlycon on aperture acquisition
>
> This commit adds an opt-in "handoff" option to earlycon=efifb and
> unregisters the EFI earlycon when a graphics driver acquires a firmware
> framebuffer aperture or removes conflicting devices.
>
>> diff --git a/drivers/firmware/efi/Kconfig b/drivers/firmware/efi/Kconfig
>> index 29e0729299f5b..3dcfcd64b1f32 100644
>> --- a/drivers/firmware/efi/Kconfig
>> +++ b/drivers/firmware/efi/Kconfig
>> @@ -219,6 +219,7 @@ config EFI_DISABLE_PCI_DMA
>>  config EFI_EARLYCON
>>  	def_bool y
>>  	depends on SERIAL_EARLYCON && !ARM
>> +	select APERTURE_HELPERS if (DRM || FB || VFIO_PCI_CORE)
>>  	select FONT_SUPPORT
>>  	select ARCH_USE_MEMREMAP_PROT
>>
>
> [Severity: Low]
> Does gating APERTURE_HELPERS on (DRM || FB || VFIO_PCI_CORE) miss other
> callers of the aperture removal helpers?
>
> When those options are disabled, CONFIG_APERTURE_HELPERS stays unset and
> the aperture removal helpers compile to no-op stubs.  Resizing a VGA BAR
> in __resource_resize_store() then skips efi_earlycon_unregister() before
> clearing PCI_COMMAND_MEMORY, leaving earlycon writing to a relocated BAR.

This is an explicit operation by user, not part of a normal system
initialization. It beyond the scope of this series.

> ls2k_bmc_probe() in drivers/mfd/ls2k-bmc-core.c also calls
> aperture_remove_conflicting_devices() without depending on DRM, FB, or
> VFIO_PCI_CORE.

Yes, it does, but with DRM=n && FB=n, ls2k_bmc_probe() will fail to set
up any display device, so EFI_EARLYCON will not conflict with it.

>> diff --git a/drivers/firmware/efi/earlycon.c b/drivers/firmware/efi/earlycon.c
>> index 4ff21ee4a0526..1ec2bfd42bf05 100644
>> --- a/drivers/firmware/efi/earlycon.c
>> +++ b/drivers/firmware/efi/earlycon.c
>> @@ -14,15 +14,25 @@
>>
>>  #include <asm/early_ioremap.h>
>>
>> -static const struct console *earlycon_console __initdata;
>> +static struct console *earlycon_console;
>>  static const struct font_desc *font;
>>  static u16 cur_line_y, max_line_y;
>>  static u32 efi_x_array[1024];
>>  static u32 efi_x, efi_y;
>>  static u64 fb_base;
>>  static bool fb_wb;
>> +static bool fb_handoff;
>>  static void *efi_fb;
>>
>> +void efi_earlycon_unregister(void)
>> +{
>> +	if (!earlycon_console || !fb_handoff)
>> +		return;
>> +
>> +	if (console_is_registered(earlycon_console))
>> +		unregister_console(earlycon_console);
>> +}
>> +
>
> [Severity: Low]
> Is there a TOCTOU race between console_is_registered() and
> unregister_console() here?
>
> Both functions acquire console_list_lock() separately, and the aperture
> callers do not serialize efi_earlycon_unregister().  Two concurrent callers
> can both call unregister_console(), causing the loser to log a duplicate
> "disabled" message and clear CON_ENABLED before returning -ENODEV.
>
> Because earlycon_console is never cleared after handoff, every later
> aperture helper call still takes console_list_lock().  Serializing the
> check and unregistration under console_list_lock() (or a local mutex with
> a handoff-done flag) would avoid both issues.

This is completely benign and fixing it isn't worth additional code
complexity.

> [ ... ]
>
>> diff --git a/drivers/video/aperture.c b/drivers/video/aperture.c
>> index 2b5a1e666e9b2..249b037562103 100644
>> --- a/drivers/video/aperture.c
>> +++ b/drivers/video/aperture.c
>
> [ ... ]
>
>> @@ -240,7 +241,13 @@ int devm_aperture_acquire_for_platform_device(struct platform_device *pdev,
>>  					      resource_size_t base,
>>  					      resource_size_t size)
>>  {
>> -	return devm_aperture_acquire(&pdev->dev, base, size, aperture_detach_platform_device);
>> +	int ret;
>> +
>> +	ret = devm_aperture_acquire(&pdev->dev, base, size, aperture_detach_platform_device);
>> +	if (!ret)
>> +		efi_earlycon_unregister();
>> +
>> +	return ret;
>>  }
>>  EXPORT_SYMBOL(devm_aperture_acquire_for_platform_device);
>
> [Severity: Medium]
> Can calling efi_earlycon_unregister() here permanently drop EFI earlycon
> if the platform driver defers or fails probe?
>
> devm_aperture_acquire() registers a devres action so aperture ownership is
> rolled back on failure, whereas unregister_console() runs
> efi_earlycon_exit() and unmaps efi_fb with no way to restore it.
>
> For example, simplefb_probe() calls this helper before
> simplefb_clocks_get(), simplefb_regulators_get(), and
> simplefb_attach_genpds(), which can return -EPROBE_DEFER.  If probe defers
> or fails later, no driver owns the display while earlycon is already gone.

This is an opt-in debugging feature. In cases like you describe, the
user can fallback to pre-existing keep_bootcon behavior.

>> @@ -284,6 +291,8 @@ static void aperture_detach_devices(resource_size_t base, resource_size_t size)
>>  int aperture_remove_conflicting_devices(resource_size_t base, resource_size_t size,
>>  					const char *name)
>>  {
>> +	efi_earlycon_unregister();
>> +
>>  	/*
>>  	 * If a driver asked to unregister a platform device registered by
>>  	 * sysfb, then can be assumed that this is a driver for a display
>> @@ -349,6 +358,8 @@ int aperture_remove_conflicting_pci_devices(struct pci_dev *pdev, const char *na
>>  	resource_size_t base, size;
>>  	int bar, ret = 0;
>>
>> +	efi_earlycon_unregister();
>> +
>>  	sysfb_disable(&pdev->dev);
>>
>>  	for (bar = 0; bar < PCI_STD_NUM_BARS; ++bar) {
>
> [Severity: Medium]
> Should efi_earlycon_unregister() check whether the device or address range
> actually conflicts with the EFI framebuffer before dropping earlycon?
>
> In aperture_remove_conflicting_pci_devices(), sysfb_disable(&pdev->dev)
> only disables sysfb for the primary framebuffer parent and
> aperture_detach_devices() checks BAR overlap, yet
> efi_earlycon_unregister() runs unconditionally.
>
> On a multi-GPU system, probing a secondary GPU or binding a secondary VGA
> device to vfio-pci in vfio_pci_vga_init() then silently drops the primary
> EFI earlycon with no replacement console.
>
> aperture_remove_conflicting_devices() and
> devm_aperture_acquire_for_platform_device() similarly ignore (base, size),
> so acquiring a non-overlapping range such as VGA_FB_PHYS_BASE in
> vga16fb_probe() also drops earlycon.
>
> Passing the physical range to efi_earlycon_unregister() and checking
> overlap against fb_base (per PCI memory BAR or against sysfb_parent_dev()
> in the PCI path) would restrict handoff to conflicting apertures.

This is too much complexity for a debugging feature. Also, as said
above, the user can fallback to pre-existing keep_bootcon behavior.

--
Best regards,
Mikhail Rudenko
