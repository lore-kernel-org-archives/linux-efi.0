Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=93.77.172.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911918;
	b=HtaSIfLgDfuKLtde5kCHQM5gQyVN80WlkbWuNdIN7aU7vsQkNq0WE5E0dC9QB6PA1v1h
	 6nu0InoiY+M28HqKuo96Ba9r/UPev0OkhnthWmDD5yE4I3STVzYeBdQq3f1/5Px2ADXTU
	 DHKzRF8WMQgbE4boW7SzVtJWtpKTgJ7DtXiQ3MWKOD8STwLDYGD+l3Ul7UuRZsHwbd6Td
	 fFpYB3wMsTBHIgh4iYxKSZaPVRbifzlnZCSaPbVshayRGYKDS32nc3/tBDRf7FOr6etBr
	 oGyrMzC6grI6NnD45opjOph9L5dGedseDSbMCAOYeoZztdaKL0TBKkAlThXmKTvCq+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911918;
	h=DMARC-Filter:Received:Received:X-Yandex-Fwd:DKIM-Signature:
	 References:User-agent:From:To:Cc:Subject:Date:In-reply-to:Message-ID:
	 MIME-Version:Content-Type;
	bh=Wgr6iwMNpXp9JhQA42gpNZE33xNFxby6NaZFBhIXV0o=;
	b=d+mfrdzpqJGRGaoJ1ceFOdfeA5WNVb7mhfTl8fqaHumwD1c1T9hMN6OmVrV0EJP6JiQx
	 uzxPpLmmUUmdXc9XL0eWvaLWaMy94UtpznkYpn/vzkLcf/OGDGoq6AVhBVkB8Rzy6uwjm
	 5iUUFrkiDPYs3t3QVvusIVTihoEiTi80ILA7bZbPWjcDkUiNhG/Q2tEFvLM0iusgWhMRT
	 niA2mkdheIlyMNZ9gZUN7WsYs7CzhrqKNKbIyuzNoXpXyapvID1oIr9/RrkV266owSELL
	 kpNR/RLXSplr2R6UPt+Kq5ccbm+rPCMy773vREP8kQZyYQugBJTWXX4Vuw0c0HpT3IQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yandex-team.ru;
	spf=pass smtp.mailfrom=yandex-team.ru;
	dkim=pass header.d=yandex-team.ru header.i=@yandex-team.ru header.a=rsa-sha256 header.s=default header.b="hn/UB2Kr";
	arc=none smtp.remote-ip=93.77.172.5
Received: from forwardcorp2e.mail.yandex.net (forwardcorp2e.mail.yandex.net [93.77.172.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DC26606A32D
	for <linux-efi@vger.kernel.org>; Thu, 10 Dec 2026 14:11:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2DC26606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=yandex-team.ru
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yandex-team.ru
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=yandex-team.ru header.i=@yandex-team.ru header.a=rsa-sha256 header.s=default header.b=hn/UB2Kr
Received: from mail-nwsmtp-smtp-corp-main-57 (unknown)
	by forwardcorp2e.mail.yandex.net (postfix) with ESMTPS id 25E7CC0854;
	Thu, 10 Dec 2026 17:11:47 +0300 (MSK)
Received: from i115078296
	by mail-nwsmtp-smtp-corp-main-57 with ESMTPSA id fBUTjC1ZNGk0-7uRY4pzp;
	Thu, 10 Dec 2026 17:11:46 +0300
X-Yandex-Fwd: 1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yandex-team.ru;
	s=default; t=1796911906;
	bh=Wgr6iwMNpXp9JhQA42gpNZE33xNFxby6NaZFBhIXV0o=;
	h=Message-ID:Date:Subject:In-reply-to:Cc:References:To:From;
	b=hn/UB2Kr3u8Ya2CgiTQNQ4j/T0A5MublbCDWXu2sb81AaxS08pLexKMJA1iGVHpTR
	 QVSaD8NOU2txVBeO7OO/X+CyCSjuyFXvk3fZy81hg4VRWXQNSQmac+z/Iixwy2bFlK
	 HK4K3c/ZRVK8M644+cBJzHSoPlKs3IDdrsXs4IWg=
Authentication-Results: mail-nwsmtp-smtp-corp-main-57; dkim=pass header.i=@yandex-team.ru
References: <20261210-efi-earlycon-v2-0-9d66cd4e5d4e@yandex-team.ru>
 <20261210-efi-earlycon-v2-3-9d66cd4e5d4e@yandex-team.ru>
 <sashiko-outbox-259860@kernel.org>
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
Subject: Re: [PATCH v2 3/3] video: aperture: hand off EFI earlycon on
 aperture ackquisition
Date: Thu, 10 Dec 2026 16:45:16 +0300
In-reply-to: <sashiko-outbox-259860@kernel.org>
Message-ID: <86h5gluswz.fsf@yandex-team.ru>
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


On 2026-12-09 at 23:15 GMT, sashiko-bot@kernel.org wrote:

> Thank you for your contribution! Sashiko AI review found 3 potential
> issues to consider:
> - [High] efi: earlycon: CONFIG_EFI_EARLYCON does not select
>   APERTURE_HELPERS
> - [Medium] video: aperture helpers unconditionally unregister EFI
>   earlycon
> - [Medium] video: devm_aperture_acquire_for_platform_device() drops
>   earlycon on defer
> --
>
> commit 47f8be1a3372f6c828f6bf651b0eddf2ae6f9e68
> Author: Mikhail Rudenko <xyzzy@yandex-team.ru>
>
> video: aperture: hand off EFI earlycon on aperture ackquisition
>
> This commit adds an opt-in handoff option to the EFI earlycon so that,
> when used with keep_bootcon, the early console is unregistered once a
> graphics driver acquires a framebuffer aperture or removes conflicting
> devices.
>
>> diff --git a/drivers/firmware/efi/earlycon.c b/drivers/firmware/efi/earlycon.c
>> index 590578f149a6c..77c8acc2d68e8 100644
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
>
> [Severity: High]
> Should CONFIG_EFI_EARLYCON select APERTURE_HELPERS so
> efi_earlycon_unregister() is called when no firmware framebuffer driver
> is built?
>
> All calls to efi_earlycon_unregister() live in drivers/video/aperture.c,
> which is only compiled under CONFIG_APERTURE_HELPERS.  Native DRM, fbdev,
> and VFIO drivers do not select it, so without a firmware framebuffer
> driver or VGA_CONSOLE the aperture helpers compile to empty stubs.
>
> When that happens, earlycon=efifb,handoff silently leaves EFI earlycon
> writing to the firmware framebuffer after a native GPU driver reprograms
> VRAM.  Adding "select APERTURE_HELPERS if (DRM || FB || VFIO_PCI_CORE)"
> to config EFI_EARLYCON, matching CONFIG_VGA_CONSOLE, avoids this.

Good finding! Will fix this in v3.

>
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
>
> [Severity: Medium]
> Can calling efi_earlycon_unregister() here permanently drop EFI earlycon
> if the caller's probe defers or fails?
>
> devm_aperture_acquire() registers devm_aperture_acquire_release() to roll
> back aperture ownership on probe failure, but efi_earlycon_unregister()
> cannot be undone.  For example, simplefb_probe() acquires the aperture
> before simplefb_clocks_get(), which can return -EPROBE_DEFER.
>
> If probe defers or fails, no graphics driver owns the display while EFI
> earlycon is already gone, silently dropping subsequent boot and error
> logs.

EFI earlycon handoff is an opt-in debugging feature. No regression for
existing use cases happens here. I'd prefer to stay simple and
explicitly not try re-enabling earlycon in case of failed FB/DRM
driver probe.

Moreover, existing calls like sysfb_disable() are also irreversible. So,
I think extra code complexity will outweigh benefits from handling
failed probes, and leave this as it is now.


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
>
> [Severity: Medium]
> Does calling efi_earlycon_unregister() unconditionally tear down EFI
> earlycon when an unrelated secondary GPU probes?
>
> Unlike sysfb_disable(&pdev->dev) and aperture_detach_devices(),
> efi_earlycon_unregister() runs without checking whether pdev owns the EFI
> framebuffer or whether any BAR overlaps fb_base.  The non-PCI helpers
> above likewise ignore their base and size arguments.
>
> On a multi-GPU system, probing a secondary PCI graphics driver will
> prematurely unregister EFI earlycon and drop boot console output before
> the primary display driver takes over.
>
> Passing the claimed range or device to efi_earlycon_unregister() and
> checking overlap with the EFI framebuffer would restrict handoff to
> conflicting apertures.

Ditto. For an opt-in debug feature, tracking FB ownership and PCI BAR's
(including PCI fixups) is extra complexity without substantial benefits.
As soon as we have any "real" FB/DRM device, earlycon has done its job
and shuts down. But I'll reconsider this if a real use case comes up.

--
Best regards,
Mikhail Rudenko
