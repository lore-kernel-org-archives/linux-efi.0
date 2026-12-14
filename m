Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.154.239.207
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797248805;
	b=oMZneJMZhJB8dA+mVAi85rimN2tNlgWm7Ut9SHNvn55a4BBwi5Y07zgGebx0T1tr9CVf
	 sBBuXQ8biX2Hmbt1SclgoqnsGnV4/NDQE09yIU5YsBnnwF25exTjYkaiS2xQlwDQ6fm/R
	 vfPG3riZNya03XBdNvfjfciBMl8CVcIErMD2Y4nOf++upPCBs/g4rFapv2CVixnJtqP9R
	 AtnguthGNKwE7/OjUHurgxrdcZ4YzVK0t8GkKS5Qrb/LnekQNvG6AtzsUxJ/OFRDYTeYg
	 V4TEXsZQRARSH67MflC+rWHV+FbuKFEyhjZoA9XbpDc7nb+sYNhuSOriyKImU/jRCzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797248805;
	h=DMARC-Filter:Received:Received:X-Yandex-Fwd:DKIM-Signature:
	 References:User-agent:From:To:Cc:Subject:Date:In-reply-to:Message-ID:
	 MIME-Version:Content-Type;
	bh=00/3aUe8l34w9U4oXOMZZpc43cAzITB7K1DNRCvdm1I=;
	b=GhYqS3GY25+ccVE0V4NPsGvha9HZSEFz84C9ffexCrS8mro2twOSNRVteFnOYV4V2Km8
	 7qLAD5MNFOZI3ElDAoFp7giiZ6xLpEYDt3ap2UR54SWAmytoSJrIfFAm0IHZ18OvkoLqm
	 T/babzNEjefJUtMuYXvd+yhYNl9cPIfVz3rm2QGctMGUtN6GaSuiFOgjB9Eoq94a5Y7FK
	 25r0E/LcQje1Z49xnym/AvrEjk0mDyViKWaS2q+s3MFr73AfX1lS36OZmWyNzB0pmeNYA
	 ePXe/PxV+MZfUPupXfKlAr6gwttZMKdZ1FdvFnOa+of0QGJ2WxPcDl0XmYtPs4twe5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yandex-team.ru;
	spf=pass smtp.mailfrom=yandex-team.ru;
	dkim=pass header.d=yandex-team.ru header.i=@yandex-team.ru header.a=rsa-sha256 header.s=default header.b=mJA8OsVJ;
	arc=none smtp.remote-ip=178.154.239.207
Received: from forwardcorp2d.mail.yandex.net (forwardcorp2d.mail.yandex.net [178.154.239.207])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFEB8606A32F;
	Mon, 14 Dec 2026 11:46:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DFEB8606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=yandex-team.ru
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yandex-team.ru
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=yandex-team.ru header.i=@yandex-team.ru header.a=rsa-sha256 header.s=default header.b=mJA8OsVJ
Received: from mail-nwsmtp-smtp-corp-main-68 (mail-nwsmtp-smtp-corp-main-68.yp-c.yandex.net)
	by forwardcorp2d.mail.yandex.net (postfix) with ESMTPS id 3ADDD800E1;
	Mon, 14 Dec 2026 14:46:35 +0300 (MSK)
Received: from i115078296
	by mail-nwsmtp-smtp-corp-main-68 with ESMTPSA id UkVcRt0aUuQ0-9hXCk6EC;
	Mon, 14 Dec 2026 14:46:34 +0300
X-Yandex-Fwd: 1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yandex-team.ru;
	s=default; t=1797248794;
	bh=00/3aUe8l34w9U4oXOMZZpc43cAzITB7K1DNRCvdm1I=;
	h=Message-ID:Date:Subject:In-reply-to:Cc:References:To:From;
	b=mJA8OsVJWBt1nyrtHVA0TRmoG8lE+gHrw80YcuAwG081cH1C+BOMlXR5SnmToW1YC
	 fdrz/qJngISUqv4yUjDh6CMA4rLPwd/r9IN7qmWCavnZGzupiwP3PPKaHOUMTduHnW
	 ltNasGpNRbDu+GBkS/4YfFZj5Ca2M84fwqommgmE=
Authentication-Results: mail-nwsmtp-smtp-corp-main-68; dkim=pass header.i=@yandex-team.ru
References: <20261210-efi-earlycon-v3-0-126a3425417c@yandex-team.ru>
 <20261210-efi-earlycon-v3-2-126a3425417c@yandex-team.ru>
 <xlv1wlpcnn2d.fsf@fmartine-thinkpadx1carbongen12.rmtes.csb>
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
Subject: Re: [PATCH v3 2/3] video: acquire firmware framebuffer apertures
 before mapping
Date: Mon, 14 Dec 2026 14:43:08 +0300
In-reply-to: <xlv1wlpcnn2d.fsf@fmartine-thinkpadx1carbongen12.rmtes.csb>
Message-ID: <86pkv484q5.fsf@yandex-team.ru>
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


On 2026-12-14 at 12:01 +01, Javier Martinez Canillas <javierm@redhat.com> wrote:

> Mikhail Rudenko <xyzzy@yandex-team.ru> writes:
>
>> efifb and simplefb acquire their framebuffer apertures after mapping the
>> framebuffer. Move acquisition ahead of mapping, so each driver claims
>> the range before accessing it.
>>
>> Also check the framebuffer size against the memory resource before
>> simpledrm acquires the aperture.
>>
>
> I think is better if you split the simpledrm change as a separate patch.
> Usually Helge merge the fbdev patches and the simpledrm change will go
> through drm-misc.

Yes, will do it in v4 soon. Should I keep your Acked-by on both resulting
patches (that will be simple mechanical split, no functional change)?

>> Signed-off-by: Mikhail Rudenko <xyzzy@yandex-team.ru>
>> ---
>
> Acked-by: Javier Martinez Canillas <javierm@redhat.com>


--
Best regards,
Mikhail Rudenko
