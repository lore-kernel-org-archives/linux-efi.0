Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797248959;
	b=2bKaircgW7BZXvYX/qd/1JlKzMRkF9iqdxfFOojuKc/gbYOYT+EKzWlYB86usBNVIyQZ
	 APkBawc+50uxx4yF8m/c13kWcfq8rpDLaGMvYORFuAmNaMPXxtKFe4mBhBJCKMeZDLYEU
	 FQ3Jh/qT94pIKdiEwrm9xiQjntePuepi29ByRH1qZYAUJwkSdbA2HPirMh4qg+1H5uZvw
	 tBSAuXU6i5EK6yCQdyUMguHJeIokwCh0JiR6+EE+TmdIGFpmc/GGSp30dTRXZvC/gEhdL
	 2ZZ4eKi1DaOXpM0GXcjBe+CkXxgtYC4IY/Hq+FHV8ISzcnUpI7JYHW34Zca7lhQIcEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797248959;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:In-Reply-To:References:Date:Message-ID:MIME-Version:
	 Content-Type;
	bh=R9CntHveFQ4fL9xosook14aaW7TmVIj2KsnsMUHfWz8=;
	b=mv8FKmuHvnr8EWWffMeukmGGUrX3WTYmRJN+wVQBhMxsgI0NkH6sT8H29Vv2hefm0Ul3
	 qVg7vRY5wPPJd18mg6IGyjjZ5YqsJe3GsbXagcLs2lNW4EJw1/KDptf0TrW/9/V+j3lyO
	 mEAtVvMXaq6DPPtrKwSIWUnKvw+Nu0GroKZfNmB82H8Olz23ZC2wR1Xwy0btpfDItJTBy
	 htE+9cMMOYSr1bjo85q+7N2UbRToWtYgNqkdp77uAhuGsLnIVNgNFy2b8aiz9uqC8ypG0
	 NczfHYFE6oEQq2Fuyr5bTPAUy1r4eeWa7nVvXwcxHuly0OzlCCVqAOgxEtvd4F17VQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="XNP7F/yG";
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=rBIGP+Dj;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03349606A31D
	for <linux-efi@vger.kernel.org>; Mon, 14 Dec 2026 11:49:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03349606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=XNP7F/yG;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=rBIGP+Dj
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797248957;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=R9CntHveFQ4fL9xosook14aaW7TmVIj2KsnsMUHfWz8=;
	b=XNP7F/yG0lz94rWNTYPpNw4eIUB2v5CfN4wCu40HjVq0d5+M47VGytq8muSDv8/7qF7zl2
	gc260a4cja0SQsfXHySas6okO5msUHICWcouFbTBeGbEm2OwrxM5JDVKOWkgt/1td6So9n
	hx/61Ut86KiozCquePjawqhmVW+Ct88=
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com
 [209.85.128.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-325-ysV-nfF9Ng-YgIGmT_qJfw-1; Mon, 14 Dec 2026 11:49:16 +0000
X-MC-Unique: ysV-nfF9Ng-YgIGmT_qJfw-1
X-Mimecast-MFC-AGG-ID: ysV-nfF9Ng-YgIGmT_qJfw_1797248955
Received: by mail-wm1-f71.google.com with SMTP id 5b1f17b1804b1-4bc1e8d04b0so16038785e9.3
        for <linux-efi@vger.kernel.org>; Mon, 14 Dec 2026 03:49:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797248955; x=1797853755; darn=vger.kernel.org;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=R9CntHveFQ4fL9xosook14aaW7TmVIj2KsnsMUHfWz8=;
        b=rBIGP+Djk2fukIV0xd5l2sjrWua4f2DdpFg2V5PAmsuHovSzbykYAQSDNTh8XVtFg3
         oAF6Exyyh0hBCorW3DCap1Hj7Pouw98duC0Alhlt5guRLsW7+4toOF5cMDooG/i0friO
         xxfNrKIMU/lxFeVaCgp92atzt0s46r8D//kox3zuWRuxip7zmNkG+gJlTQJnAHg9UHgx
         JX/6/UbxNUBsMMQTTNcaEkIOWHyebxGw3UOhhclsPoDnaKHcoBawFEjBfy5OJkTKmTI/
         xAIwhLIKLY0GmHMd6BDnygU1LbTVhsTc0Gm2V7WBR6gkAVKaSsTfQWMG1viBmq7dbNzK
         ca4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797248955; x=1797853755;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=R9CntHveFQ4fL9xosook14aaW7TmVIj2KsnsMUHfWz8=;
        b=G9h/CP9Neki2mJVp4l2nycioUukufoJY2VzbeACInFxIg+stQ8duNchCm/rV+8k6t5
         B4ACzhNVp+3EKSdLNpwUDZXALjH0NOhU0colsPjWi1i1IBKUlecPiFcUvyAPEEbkc7M9
         uczB4M7z4sc/T866Q6QEVQeO+xe/5BNzDZzMoGhMcgoq8zKM1kT54TuAvFm5lgH1UpmX
         DvKF08wcz1zD8Ly0NqSJhxeKxvvc7w9Bas2UL1eOm+18ahyKrZ39sAPetizlIe8SisFJ
         VY5BWHPDwdYOGzAqjz9o0ie5kX5O2VHSyeHPavoJMUzvispzmPWnAz2F+2EYZ030yihM
         jtIg==
X-Gm-Message-State: APuU4Z+r6KmV5PlqwwMYBRxbH8m+FYwg+aZpRstro+3X4xjTwBriNprf
	tlJecMFbJNPm/Az+NLOP5lXRHSLKt8Tq5r/WgBnJu4SwPAyxEgyFwj3F0u6loLvpsAQGqHhhiD2
	qtYGDmhFPT4IYvxCyyjJy1hJ1kuf0G/5SxRuyVg4mTjQlCGPU1KdsqJKVpGWRWw==
X-Gm-Gg: AZFdTZfLg4W9b9p0sNWbnvhpM/iimXKsQRa+WrJptGyVlioxc7v0AzCmWGMZAQVBBio
	miDmPeEIOxZFuhtV6G5j+YRqIMh075FPKO+xCG6mSdrmI3gkJhA6qQHQB1t7aqqhSliy7P3LUjV
	3WPVUqLU1PkYuoYDKEpMMaIrKtOMQSbZ4WkRDZPv60dz7GPPeq0xmjFnn7bSY+npTUBnuCa/U9N
	syAtqrabKqgobXO9Iv+K/qmsnXXCg1KdlSBueglT9ECM3VFZeRdUwMtvp232LgKofBN75dHOM50
	oiDlidZeT18u8OM+rwAXX7EGkiOFXGXkFVl+wzK6Sw+9ywj0tEIAHFUCCZ3g4kp8JF9fEw88jvj
	+X4IsGDDNZLxx8UpFBHd01/C6y2nX+LyW0yGjxOCE+jMBeR2awXg0GU83/Uxi0K5wkv1QGfQk2O
	ihVZe77Jyg1KNC6y6Jj2gOhjv01r/n0oGt6Ma54Uc=
X-Received: by 2002:a05:600c:1c06:b0:4bc:c059:a342 with SMTP id 5b1f17b1804b1-4bcc059a604mr69594955e9.9.1797248954780;
        Mon, 14 Dec 2026 03:49:14 -0800 (PST)
X-Received: by 2002:a05:600c:1c06:b0:4bc:c059:a342 with SMTP id 5b1f17b1804b1-4bcc059a604mr69594385e9.9.1797248954192;
        Mon, 14 Dec 2026 03:49:14 -0800 (PST)
Received: from localhost (62-151-111-63.jazzfree.ya.com. [62.151.111.63])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd84d3c197sm41756935e9.9.2026.12.14.03.49.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 03:49:13 -0800 (PST)
From: Javier Martinez Canillas <javierm@redhat.com>
To: Mikhail Rudenko <xyzzy@yandex-team.ru>, Ard Biesheuvel
 <ardb@kernel.org>, Ilias Apalodimas <ilias.apalodimas@linaro.org>, Thomas
 Zimmermann <tzimmermann@suse.de>, Maarten Lankhorst
 <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, Peter
 Jones <pjones@redhat.com>, Helge Deller <deller@gmx.de>, Hans de Goede
 <hansg@kernel.org>, Jonathan Corbet <corbet@lwn.net>, Shuah Khan
 <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>
Cc: linux-efi@vger.kernel.org, linux-kernel@vger.kernel.org,
 dri-devel@lists.freedesktop.org, linux-fbdev@vger.kernel.org,
 linux-doc@vger.kernel.org, Mikhail Rudenko <xyzzy@yandex-team.ru>
Subject: Re: [PATCH v3 3/3] video: aperture: hand off EFI earlycon on
 aperture ackquisition
In-Reply-To: <20261210-efi-earlycon-v3-3-126a3425417c@yandex-team.ru>
References: <20261210-efi-earlycon-v3-0-126a3425417c@yandex-team.ru>
 <20261210-efi-earlycon-v3-3-126a3425417c@yandex-team.ru>
Date: Mon, 14 Dec 2026 12:49:12 +0100
Message-ID: <xlv1tskgnkuf.fsf@fmartine-thinkpadx1carbongen12.rmtes.csb>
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

Mikhail Rudenko <xyzzy@yandex-team.ru> writes:

> With keep_bootcon, EFI earlycon can keep writing to the firmware
> framebuffer while a graphics driver takes over. Add a handoff option
> that unregisters it after framebuffer/drm device successfully acquires
> its aperture or when a conflicting-device removal helper is
> called. The option opt-in, default behavior is preserved.
>

I think you meant "The option is opt-in" here?

> When handoff option is effective, unregister the EFI earlycon when a
> graphics device driver ackquires aperture (unless it was unregistered

Is acquires. You have typos here and in the subject line.

> earlier).
>
> Signed-off-by: Mikhail Rudenko <xyzzy@yandex-team.ru>
> ---

I think all this makes sense.

[...]

> @@ -240,7 +241,13 @@ int devm_aperture_acquire_for_platform_device(struct platform_device *pdev,
>  					      resource_size_t base,
>  					      resource_size_t size)
>  {
> -	return devm_aperture_acquire(&pdev->dev, base, size, aperture_detach_platform_device);
> +	int ret;
> +
> +	ret = devm_aperture_acquire(&pdev->dev, base, size, aperture_detach_platform_device);
> +	if (!ret)
> +		efi_earlycon_unregister();
> +

The only thing I don't like that much is to have calls to EFI earlycon
specific helpers here. I know that efifb is the only framebuffer-based
earlycon but what if in the future a DT based or something is added ?

Maybe instead the aperture helpers could track an earlycon console and
provide a aperture_set_earlycon() or similar helper to allow earlycon
drivers to set a console that needs to be unregistered ?

Then efi_earlycon_setup() can do something like:

        if (fb_handoff)
                aperture_set_earlycon(device->con);


and then the aperture helpers just call to aperture_retire_earlycon()
that will have the logic to unregister the earlycon set:

static void aperture_retire_earlycon(void)
{
       if (aperture_earlycon && console_is_registered(aperture_earlycon))
               unregister_console(aperture_earlycon);
}

Or maybe I'm making this more complicated that it should be and we could
refactor if we ever have another framebuffer earlycon besides efifb...

Anyway, I agree is a good idea regardless of how is made.

Acked-by: Javier Martinez Canillas <javierm@redhat.com>

-- 
Best regards,

Javier Martinez Canillas
Core Platforms
Red Hat
