Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.154.239.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797255345;
	b=TKk5uMgiWeaDGABYbD8pAYWpeYMUINfSt7WFPpihgLY2Bjtk0p3NrGLP2JvD2kduR39T
	 2Qn6BRpO3ZVKWVp4TWTQDtvHy57TobgON7k/mRvH5LK4z3KMlRlJtdfS/MhuFNDiqVyoM
	 2ZyJDKn33UGK/JQtBc4uBs/B8J3o0yCvhFCZC3qKFioNj01oSwNABDey47UplZ+XpfJ86
	 RZoreWwgHMX7a2BdXu/afmDxDA/JlZi/w+YOWu2g/SpZ8qWfWT8JM7mZHZMkveWwCieZb
	 Hd+nUVS5nvViraRpbRjB4y2rW1k6OHIRebcO/CnE8AIF5T67x4+/jWX0fP5ZoRi7DAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797255345;
	h=DMARC-Filter:Received:Received:X-Yandex-Fwd:DKIM-Signature:
	 References:User-agent:From:To:Cc:Subject:Date:In-reply-to:Message-ID:
	 MIME-Version:Content-Type;
	bh=ENOLZRkvHNsitEHzp42GFKAi1+Ji2GFNHpbR0VUUsmY=;
	b=U4KbgSIEQ/jviZ8T4mUF35vsq5Zsjlvw68XznzxQ0P59kdJ6NLzYbkxvzyFKKgTrp/v+
	 IqoNObOlgJCgN1ovuvxMSv9oB87CXWkgcdq5Vdk6BSQRwzZpa2Ah8AoC9SmToGvh6hoqc
	 KzhBssFukNUrViwyBfBwtiIR//568omc/TOQq/OPL8aMwnp+RrUx3hVx0t1GyGVdDQuVG
	 2CSBAs9SV1Z+zHl2EObbhOY9khFgDVYIexqSEafLKNB2KUbKu4AMdCZiQuTwmxNvI61LO
	 oA8Zm6VCwID3Q/ELymO0gClYBfhOKIv7/KUQCyf7sciFuAYyly+OR9fddbWJWSEnwdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yandex-team.ru;
	spf=pass smtp.mailfrom=yandex-team.ru;
	dkim=pass header.d=yandex-team.ru header.i=@yandex-team.ru header.a=rsa-sha256 header.s=default header.b=Bk6QffZx;
	arc=none smtp.remote-ip=178.154.239.200
Received: from forwardcorp1d.mail.yandex.net (forwardcorp1d.mail.yandex.net [178.154.239.200])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AEA4606A327;
	Mon, 14 Dec 2026 13:35:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2AEA4606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=yandex-team.ru
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yandex-team.ru
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=yandex-team.ru header.i=@yandex-team.ru header.a=rsa-sha256 header.s=default header.b=Bk6QffZx
Received: from mail-nwsmtp-smtp-corp-main-68 (mail-nwsmtp-smtp-corp-main-68.yp-c.yandex.net)
	by forwardcorp1d.mail.yandex.net (postfix) with ESMTPS id 74FBF8065C;
	Mon, 14 Dec 2026 16:35:34 +0300 (MSK)
Received: from i115078296
	by mail-nwsmtp-smtp-corp-main-68 with ESMTPSA id UZXNvC1aG0U0-4VrR5Vzq;
	Mon, 14 Dec 2026 16:35:33 +0300
X-Yandex-Fwd: 1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yandex-team.ru;
	s=default; t=1797255333;
	bh=ENOLZRkvHNsitEHzp42GFKAi1+Ji2GFNHpbR0VUUsmY=;
	h=Message-ID:Date:Subject:In-reply-to:Cc:References:To:From;
	b=Bk6QffZxMF4rMKh+oLoVzMxflltNLo576Fd1Dd0fFn7z32uLREOWurBMs0S1RxVPP
	 KvE/kPVWWdHl/+fzow9dHA2DKc0nZuthLadzCniXaiiyPzyzSE5SRCDTPC4mNBRCtm
	 w37FvUCVCHwgSpU4sCjUCakaJsfbyOm31lVdgYqs=
Authentication-Results: mail-nwsmtp-smtp-corp-main-68; dkim=pass header.i=@yandex-team.ru
References: <20261210-efi-earlycon-v3-0-126a3425417c@yandex-team.ru>
 <20261210-efi-earlycon-v3-3-126a3425417c@yandex-team.ru>
 <xlv1tskgnkuf.fsf@fmartine-thinkpadx1carbongen12.rmtes.csb>
User-agent: mu4e 1.10.9; emacs 31.1
From: Mikhail Rudenko <xyzzy@yandex-team.ru>
To: Javier Martinez Canillas <javierm@redhat.com>
Cc: Ard Biesheuvel <ardb@kernel.org>, Ilias Apalodimas
 <ilias.apalodimas@linaro.org>, Thomas  Zimmermann <tzimmermann@suse.de>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard
 <mripard@kernel.org>, David Airlie <airlied@gmail.com>, Simona Vetter
 <simona@ffwll.ch>, Peter  Jones <pjones@redhat.com>, Helge Deller
 <deller@gmx.de>, Hans de Goede <hansg@kernel.org>, Jonathan Corbet
 <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap
 <rdunlap@infradead.org>, linux-efi@vger.kernel.org,
 linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-fbdev@vger.kernel.org, linux-doc@vger.kernel.org
Subject: Re: [PATCH v3 3/3] video: aperture: hand off EFI earlycon on
 aperture ackquisition
Date: Mon, 14 Dec 2026 15:00:52 +0300
In-reply-to: <xlv1tskgnkuf.fsf@fmartine-thinkpadx1carbongen12.rmtes.csb>
Message-ID: <86ld5s7zod.fsf@yandex-team.ru>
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


On 2026-12-14 at 12:49 +01, Javier Martinez Canillas <javierm@redhat.com> wrote:

> Mikhail Rudenko <xyzzy@yandex-team.ru> writes:
>
>> With keep_bootcon, EFI earlycon can keep writing to the firmware
>> framebuffer while a graphics driver takes over. Add a handoff option
>> that unregisters it after framebuffer/drm device successfully acquires
>> its aperture or when a conflicting-device removal helper is
>> called. The option opt-in, default behavior is preserved.
>>
>
> I think you meant "The option is opt-in" here?
>
>> When handoff option is effective, unregister the EFI earlycon when a
>> graphics device driver ackquires aperture (unless it was unregistered
>
> Is acquires. You have typos here and in the subject line.
>

Oh, typos! So embarassing.. Will address this in v4.

>> earlier).
>>
>> Signed-off-by: Mikhail Rudenko <xyzzy@yandex-team.ru>
>> ---
>
> I think all this makes sense.
>
> [...]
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
>
> The only thing I don't like that much is to have calls to EFI earlycon
> specific helpers here. I know that efifb is the only framebuffer-based
> earlycon but what if in the future a DT based or something is added ?
>
> Maybe instead the aperture helpers could track an earlycon console and
> provide a aperture_set_earlycon() or similar helper to allow earlycon
> drivers to set a console that needs to be unregistered ?
>
> Then efi_earlycon_setup() can do something like:
>
>         if (fb_handoff)
>                 aperture_set_earlycon(device->con);
>
>
> and then the aperture helpers just call to aperture_retire_earlycon()
> that will have the logic to unregister the earlycon set:
>
> static void aperture_retire_earlycon(void)
> {
>        if (aperture_earlycon && console_is_registered(aperture_earlycon))
>                unregister_console(aperture_earlycon);
> }
>
> Or maybe I'm making this more complicated that it should be and we could
> refactor if we ever have another framebuffer earlycon besides efifb...

I'd postpone the refactoring until we have the second framebuffer-based
early console.

Aperture helpers already know about special cases like sysfb and vgacon,
so teaching them about EFI earlycon does not seem like a significant
architectural fiasco to me...

> Anyway, I agree is a good idea regardless of how is made.
>
> Acked-by: Javier Martinez Canillas <javierm@redhat.com>

Overall, thanks for reviewing this and the other patches!

--
Best regards,
Mikhail Rudenko
