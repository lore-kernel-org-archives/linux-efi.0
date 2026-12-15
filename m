Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.154.239.207
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797332219;
	b=N0gsIp2T4C7EZso3AQvB9M4Qv9OcP9H7nbIQ9vW4bzwYbJIDxhuyY3ixDEM054EaIU+K
	 Pwx09Cl+ZdS91hHzlwApuT624hXl3nFNN7E58yZVUOxiwiWyihGPww2QhSOO56vv3+e2f
	 0VjIFx8OVRgSva8PD63QvwfswZ+LNNOpym23dndWJl75nZ7aM+PKePgO5PYgf4CK8Vzv+
	 BN84su65namQrl+Ud937c7jzJqcUu8KR6OnlFBCRJnNNUOQmIGpTcAhlTM0zuiHsthumE
	 YRniP2CHPS5+h/KrjjxZswPG+k35K/sB7XaZc1m0nvEYgSBGtoJmSwWKV2J4F1w8MXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797332219;
	h=DMARC-Filter:Received:Received:X-Yandex-Fwd:DKIM-Signature:
	 References:User-agent:From:To:Cc:Subject:Date:In-reply-to:Message-ID:
	 MIME-Version:Content-Type;
	bh=4PJDwTeZeu1UXM0Rn/fiVqQEWxaeGEqTM3M5UIgH26M=;
	b=0kERZU2DK4ZEXZuSBIFiZXrG/Ogefs2KGaGSeevNSBwZCrE4hVnYN7Vu14is3zaVadiF
	 O/NZLsfrdLILAbkvaP5Se1A8zUR4vVl9lDdp5D1CSVVgnkDCdeVq8VeOrW9k1cVjrS1FG
	 m8NiNh2tHnh5Q2m5+NygcXEVmmvwhjCB8IaVb6SCu2CRgT+vwZZPhzMYzlhHr6T9jgRU1
	 H6JSJ8Q7+mgntAkL7ThxyEmSg4feMjw6hPMUvGEzYE1BplFwCSdbuD5pPfb+gVzOWdAm8
	 tnaBP+VCOk8jNO2UY3isUmt3IicY/I+awtHD2e17w1DFV44VFoVY86c8bjef+WXhiWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yandex-team.ru;
	spf=pass smtp.mailfrom=yandex-team.ru;
	dkim=pass header.d=yandex-team.ru header.i=@yandex-team.ru header.a=rsa-sha256 header.s=default header.b=ULkggLlr;
	arc=none smtp.remote-ip=178.154.239.207
Received: from forwardcorp2d.mail.yandex.net (forwardcorp2d.mail.yandex.net [178.154.239.207])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA6F6606A31F
	for <linux-efi@vger.kernel.org>; Tue, 15 Dec 2026 10:56:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA6F6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=yandex-team.ru
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yandex-team.ru
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=yandex-team.ru header.i=@yandex-team.ru header.a=rsa-sha256 header.s=default header.b=ULkggLlr
Received: from mail-nwsmtp-smtp-corp-main-57 (mail-nwsmtp-smtp-corp-main-57.yp-c.yandex.net)
	by forwardcorp2d.mail.yandex.net (postfix) with ESMTPS id 4E89680236;
	Tue, 15 Dec 2026 13:56:54 +0300 (MSK)
Received: from i115078296
	by mail-nwsmtp-smtp-corp-main-57 with ESMTPSA id ouVCMD1ecW20-YLPeSIRu;
	Tue, 15 Dec 2026 13:56:53 +0300
X-Yandex-Fwd: 1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yandex-team.ru;
	s=default; t=1797332213;
	bh=4PJDwTeZeu1UXM0Rn/fiVqQEWxaeGEqTM3M5UIgH26M=;
	h=Message-ID:Date:Subject:In-reply-to:Cc:References:To:From;
	b=ULkggLlrEYtOtXYZ6n+oYteA1VNP4J/4Nfafgh5Lv3UhRHOj5COdUHkHyG/aOnknx
	 7mgGL0kTR1/lCOMXaz0xpk5L+OqOEYsFUxcgRQmxJGmkpoKfX0+ho9GwMxCE+3ggbF
	 15OsRdvBJASnPplo2mbCmtwO2WCnnFPHNWu15M+A=
Authentication-Results: mail-nwsmtp-smtp-corp-main-57; dkim=pass header.i=@yandex-team.ru
References: <20261214-efi-earlycon-v4-0-b4b2bb62a6e4@yandex-team.ru>
 <20261214-efi-earlycon-v4-2-b4b2bb62a6e4@yandex-team.ru>
 <sashiko-outbox-268767@kernel.org>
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
Subject: Re: [PATCH v4 2/4] fbdev: acquire firmware framebuffer apertures
 before mapping
Date: Tue, 15 Dec 2026 13:41:34 +0300
In-reply-to: <sashiko-outbox-268767@kernel.org>
Message-ID: <86cxr295hq.fsf@yandex-team.ru>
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


On 2026-12-14 at 14:48 GMT, sashiko-bot@kernel.org wrote:

> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [High] fbdev: simplefb: AB-BA deadlock on -EPROBE_DEFER after early
>   aperture acquire
> --
>
> commit ff5bac122dfe845475322e1f30a173cf4e789057
> Author: Mikhail Rudenko <xyzzy@yandex-team.ru>
>
> fbdev: acquire firmware framebuffer apertures before mapping
>
> This commit moves devm_aperture_acquire_for_platform_device() ahead of
> framebuffer mapping in efifb_probe() and simplefb_probe() so each driver
> claims its aperture before mapping the range.
>
>> diff --git a/drivers/video/fbdev/simplefb.c b/drivers/video/fbdev/simplefb.c
>> index 60e5dcec201ff..f682ead384bf6 100644
>> --- a/drivers/video/fbdev/simplefb.c
>> +++ b/drivers/video/fbdev/simplefb.c
>> @@ -599,6 +599,12 @@ static int simplefb_probe(struct platform_device *pdev)
>>  	par->size = info->fix.smem_len;
>>
>>  	info->fbops = &simplefb_ops;
>> +	ret = devm_aperture_acquire_for_platform_device(pdev, par->base, par->size);
>> +	if (ret) {
>> +		dev_err(&pdev->dev, "Unable to acquire aperture: %d\n", ret);
>> +		goto error_fb_release;
>> +	}
>> +
>>  	info->screen_base = ioremap_wc(info->fix.smem_start,
>>  				       info->fix.smem_len);
>>  	if (!info->screen_base) {
>
> [Severity: High]
> Can acquiring the aperture here introduce an ABBA deadlock between
> device_lock(&pdev->dev) and apertures_lock when probe defers?
>
> simplefb_clocks_get(), simplefb_regulators_get(), and
> simplefb_attach_genpds() run after this point and can return -EPROBE_DEFER
> on Device Tree systems.  When probe defers, really_probe() runs
> devm_aperture_acquire_release() while still holding device_lock(&pdev->dev).
>
> If devm_aperture_acquire_release() reads ap->dev before a concurrent native
> GPU driver enters aperture_detach_devices() and clears ap->dev, the two
> paths lock in opposite orders:

Thinking more of it: this deadlock scenario is preexisting, requires
very specific configuration (-EDEFER when probing simplefb leading to
devm_aperture_acquire_release() with concurrent GPU driver probing at
the same moment), and the time window is tiny. I'll reduce possible ways
to trigger it by moving devm_aperture_acquire_for_platform_device()
after call which can return -EDEFER, but fixing the root cause belongs
to a seperate patch.

> CPU0                              CPU1
> ----                              ----
> lock(&pdev->dev.mutex)
>                                   lock(&apertures_lock)
> lock(&apertures_lock)
>                                   lock(&pdev->dev.mutex)
>
>  *** DEADLOCK ***
>
> CPU0: __device_attach() -> really_probe() -> device_unbind_cleanup()
>       -> devm_aperture_acquire_release()
> CPU1: aperture_detach_devices() -> aperture_detach_platform_device()
>       -> platform_device_unregister() -> device_del()
>
> Both simplefb and the native GPU driver hang during boot, and any later
> driver acquiring apertures_lock blocks as well.
>
> Moving clock, regulator, and genpd acquisition ahead of
> devm_aperture_acquire_for_platform_device(), as simpledrm_device_create()
> does, avoids publishing the aperture across -EPROBE_DEFER since none of
> them use info->screen_base.


--
Best regards,
Mikhail Rudenko
