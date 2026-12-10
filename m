Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.154.239.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796939767;
	b=ojEHog9tLR8YMtdZCT6lQwK2/8JHwmcu+UPlhNtWlNg/CuE1MsH6Rx9nblOV63X0wckn
	 XRgGDkNys73LBjOOtmio/9jmUvW6Lp/wa9sUlpAer4wEhYSK9hwb0DgZEH/ojZCaOxv1q
	 XepOVRIUxnAYHWsnw4ujyl9Nc7kiKklwEOL+yZk3oKT5gDiS41+0kRutSK5fNDllgez55
	 deQaaJLAaOFH8oDW+h3EO3FBLksBEuPn4xsTuBjYYAta3yOgcm/y7aWI7VK601Qm79yj7
	 TwsRy4kVxhcyUx5W09BLAIzBMTs7NKrcxRDVLaArJNI4iALVrJbVoNC0CesAf8DITpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796939767;
	h=DMARC-Filter:Received:Received:X-Yandex-Fwd:DKIM-Signature:
	 References:User-agent:From:To:Cc:Subject:Date:In-reply-to:Message-ID:
	 MIME-Version:Content-Type;
	bh=GD/IkjnXNXL4NFy+OzLT6zAiCrZNWwsipss0vdMwrEk=;
	b=Ewvx8GgMxj6lcYc0LwxkCLZt+/LvfoFG1g2YGvfFn3XJ6qkaEVfcxAtX7Nzv8WUEFBkY
	 xXQ/XVnB10XGkSJGREloGh2FedB2tklxeuSUI6xy65yVttFoaNM+Pgc0ehvXGmUgimjyb
	 5/EQNQNRDf0EBOVXjtmEXcpVCfB9/RuQz12YMmq2ksci0WPzs+VZeUa1TgsC/id0ogzdC
	 7+P+lIUBz2unoOkkBlY+fFh25jDpIGXzP7dBC2uF68cHBB184CDgGmR4wPfhToT2KdYsG
	 mIoD9ioqIUvrNk05dW0SwK5QcYw+ATDe/QMOhAE5SXRvf5PfDX1w7ksriB+JfhFgDeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yandex-team.ru;
	spf=pass smtp.mailfrom=yandex-team.ru;
	dkim=pass header.d=yandex-team.ru header.i=@yandex-team.ru header.a=rsa-sha256 header.s=default header.b=AmU5f1Nx;
	arc=none smtp.remote-ip=178.154.239.200
Received: from forwardcorp1d.mail.yandex.net (forwardcorp1d.mail.yandex.net [178.154.239.200])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2021606A31D;
	Thu, 10 Dec 2026 21:56:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2021606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=yandex-team.ru
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yandex-team.ru
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=yandex-team.ru header.i=@yandex-team.ru header.a=rsa-sha256 header.s=default header.b=AmU5f1Nx
Received: from mail-nwsmtp-smtp-corp-main-57 (mail-nwsmtp-smtp-corp-main-57.yp-c.yandex.net)
	by forwardcorp1d.mail.yandex.net (postfix) with ESMTPS id 1159380E74;
	Fri, 11 Dec 2026 00:56:02 +0300 (MSK)
Received: from i115078296
	by mail-nwsmtp-smtp-corp-main-57 with ESMTPSA id wtbkXX1ZQ0U0-0wG99PIP;
	Fri, 11 Dec 2026 00:56:01 +0300
X-Yandex-Fwd: 1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yandex-team.ru;
	s=default; t=1796939761;
	bh=GD/IkjnXNXL4NFy+OzLT6zAiCrZNWwsipss0vdMwrEk=;
	h=Message-ID:Date:Subject:In-reply-to:Cc:References:To:From;
	b=AmU5f1Nx+tMd2A6vfc98cK2/HfOpbN+oMazhrY+O9Jz3fmt1OxC05smnVqpO7JzZe
	 hPEAwaz0MkRG2g3pSRL9p8BuYLUw96Xj8k0cqAoOhy76tWcwGtXh6att8xTk0UFp/Z
	 Cf2gB9TTet8F3tQqUgikrp4tHfOKNkU6Oe2dGACA=
Authentication-Results: mail-nwsmtp-smtp-corp-main-57; dkim=pass header.i=@yandex-team.ru
References: <20261210-efi-earlycon-v3-0-126a3425417c@yandex-team.ru>
 <20261210-efi-earlycon-v3-3-126a3425417c@yandex-team.ru>
 <306859a9-e548-4939-9130-7f1d0adc8251@app.fastmail.com>
User-agent: mu4e 1.10.9; emacs 31.1
From: Mikhail Rudenko <xyzzy@yandex-team.ru>
To: Ard Biesheuvel <ardb@kernel.org>
Cc: Ilias Apalodimas <ilias.apalodimas@linaro.org>, Thomas Zimmermann
 <tzimmermann@suse.de>, Javier Martinez Canillas <javierm@redhat.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard
 <mripard@kernel.org>, David Airlie <airlied@gmail.com>, Simona Vetter
 <simona@ffwll.ch>, Peter Jones <pjones@redhat.com>, Helge Deller
 <deller@gmx.de>, Hans de Goede <hansg@kernel.org>, Jonathan Corbet
 <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap
 <rdunlap@infradead.org>, linux-efi@vger.kernel.org,
 linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-fbdev@vger.kernel.org, linux-doc@vger.kernel.org
Subject: Re: [PATCH v3 3/3] video: aperture: hand off EFI earlycon on
 aperture ackquisition
Date: Fri, 11 Dec 2026 00:26:48 +0300
In-reply-to: <306859a9-e548-4939-9130-7f1d0adc8251@app.fastmail.com>
Message-ID: <868q1wvlzm.fsf@yandex-team.ru>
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


Hi Ard,

On 2026-12-10 at 18:48 +01, "Ard Biesheuvel" <ardb@kernel.org> wrote:

> On Thu, 10 Dec 2026, at 18:41, Mikhail Rudenko wrote:
>> With keep_bootcon, EFI earlycon can keep writing to the firmware
>> framebuffer while a graphics driver takes over. Add a handoff option
>> that unregisters it after framebuffer/drm device successfully acquires
>> its aperture or when a conflicting-device removal helper is
>> called. The option opt-in, default behavior is preserved.
>>
>> When handoff option is effective, unregister the EFI earlycon when a
>> graphics device driver ackquires aperture (unless it was unregistered
>> earlier).
>>
>
> Why would we ever want non-handoff behavior? Shouldn't we just do this
> by default?

This series tries to be backward compatible and require explicit opt-in
for the new feature. This way we don't break existing users' workflow,
but at the same time we can be quite liberal in what we implement:
i.e. prefer simplicity and do the easiest thing (nothing) in cases like
failed FB/DRM probes and multiple GPUs.

On the other hand, if we could drop compatibility (this is a debugging
feature after all, and compatibility guarantee is not that strong, I
guess), I would've done it like this:

1. "earlycon=efifb" does handoff like this series implements
(specifically, handoff at real FB/DRM probe, not dummycon).
2. "earlycon=efifb keep_bootcon" disables handoff.

One drawback here is that we'll porbably need to teach generic
register_console() to exempt EFI earlycon from conventional boot console
unregistration rules.

As you can see, there both pro and contra arguments for changing the
default. I don't have a strong opinion at this point. What do you think?

> (note that this is a question, not an invitation to respin the series
> with that change without any discussion whatsoever)


--
Best regards,
Mikhail Rudenko
