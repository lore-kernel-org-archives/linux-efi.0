Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797249267;
	b=fiTzoGdnPqSLjUylQL8Pb/R6bQoD0DkS+DCnC2IWeQkEEYQnHBq79hJWvmnZsrtjueNQ
	 EuUeb+Y/Wv7lbRRPvCL04be6N/21rJkrlSv3nTkcN3TTxWUTivGNrPGrCCe76ndUAC/nD
	 SnGrR5D+IeoqFI+lkd/3SaiZb2eNHIKGz9vxR9l0ZoWvovH36Zr0e6ZPVKr4aC2Ti/Trn
	 uRkIDt3w9ZKxrk49/m/JlCUX3+kgE0JP9HHQX6zJUo4Iz3I6doEDTfZS9eUSNiQlM0vne
	 Ar3zjhapCeCRrFJPpE+QCxG+4ZiGzGupRs/7Dwq63qYZ2yzO18vByF4U8jm2b74VB7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797249267;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:In-Reply-To:References:Date:
	 Message-ID:MIME-Version:Content-Type;
	bh=+yPf/JDD3MhekljUuIyCb3AEKEFvtkPO5HqxLxWwwEk=;
	b=oUM/4lRJApUA2wJyUp6YXaUsraqBXrf10oLfO58SXGdH3y++W2N8xtqC9dj2LrXl8o6u
	 6Rk2nruVuvMGLX1KfdlPAHyP/buHCWBa9B0ndjLFWf5j5mxj80/GcVWn6ztjOtHdj/1nF
	 fZ4RRVOS5wp3z0klKvNs6/96GWZGPrvYBqR7N5Iadmy9ajzo1bfyQI5VBouFfKiOctRtE
	 u1lp/lvPbCXKDGTsUmDmVeBUEd28TM5YuNlX8R73Ul2ov5SXm1tIWQ69VYDVCHHadTSWe
	 8XyA105jRDLYnatDkmVDn5QE7z9jiGKWzpRAGzQyImd3YwE8waZ+jsqO8B0RWtbzIkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=AKxM9v+A;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=kCBKMU8c;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 039D2606A327
	for <linux-efi@vger.kernel.org>; Mon, 14 Dec 2026 11:54:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 039D2606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=AKxM9v+A;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=kCBKMU8c
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797249266;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=+yPf/JDD3MhekljUuIyCb3AEKEFvtkPO5HqxLxWwwEk=;
	b=AKxM9v+AooEFVJh/XqFBoSs7NiVT959KT0hy995idZ0ow2JQGMJpXpuwjLS4FY4fTClqlD
	fzRiUq9q6zs28NTCEOUbj40l1jA845P7yrXicmEKF5R/oirCbotRjCjm7jF2f6Jr0V1MeI
	tIn/hSa9rsXRnGrHJnN2CRUFkAPIUgo=
Received: from mail-wm1-f72.google.com (mail-wm1-f72.google.com
 [209.85.128.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-679-QZRfA7q7MbaEFHyGQR6lpw-1; Mon, 14 Dec 2026 11:54:24 +0000
X-MC-Unique: QZRfA7q7MbaEFHyGQR6lpw-1
X-Mimecast-MFC-AGG-ID: QZRfA7q7MbaEFHyGQR6lpw_1797249263
Received: by mail-wm1-f72.google.com with SMTP id 5b1f17b1804b1-4bc1c59895aso20624955e9.1
        for <linux-efi@vger.kernel.org>; Mon, 14 Dec 2026 03:54:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797249263; x=1797854063; darn=vger.kernel.org;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+yPf/JDD3MhekljUuIyCb3AEKEFvtkPO5HqxLxWwwEk=;
        b=kCBKMU8c9hNfqgTRxZgcVdi9VBQZ4iZ76vKBwf7+Dao5I5lvrvi0NzmrSz9/K3wsSV
         myI261g1lixM0P/nSSatwc4N2aHZ6h3VheRBVNL3QQaaxh4tcgmmtyslbKQHxAtzKX8j
         zIBFtuamVtR+GFtFMLb9INwoU3apsQajmxhEcsedqr93zJGlIqxsVutKAmM+395uQ7E7
         mV1B7DHSGrXjdSl8lXm6sWhokF9rdRZU5HC2ySnpRxssS6OhHibkpVBSu20a3TejE+qg
         HXtXk0b4orvcxP4WnE3rAZKeinHqGaNHJ5v4UAcmEsdIlAhmcEFMUu1YghTp3iA9Xzzi
         8A5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797249263; x=1797854063;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+yPf/JDD3MhekljUuIyCb3AEKEFvtkPO5HqxLxWwwEk=;
        b=gtlBnFZhfxNt1q4Qlxomv+TyTuIBtM8GLtz0kP0qjxzK7ga3EydbcopYEx2AsRcNE5
         TnGplNVp06DwHwzuB0cJjs1ycNvptX1Jc8gOG7pU4atVdLPSBmTL0g5kRO0cW/e7O80r
         KKiY11KrA05xeQ1/YRCy2T31BzNAv6haMt5QLUkPnf5srBEbzYC2aUv2+vgd77RhOgd6
         AYQxj55Scze0l8m7I5oKpR9ymR8UlN6/qiUYhhxBuFnR0IRfpAy9lHER3vrOIx1d6L9W
         aBGSkHs7RV89fI0ifbmAiPCUsHxbRSCCwbHPwjYW5knPOk39chWV7zOnPhjkry2RENpP
         yAsA==
X-Forwarded-Encrypted: i=1; AL+hErGupC+Uux+vCFtLk1iYNiq4zGT7cjxxdGcV6WCPWrOKFgFNuJpBBcyqV+X9aqgfUYGXmDXslxX4mWM=@vger.kernel.org
X-Gm-Message-State: APuU4Z+zoa7SEtrrc+4rZJkgBnR2LE2TZNr/yNscWqjhDr/AvY1+rfUB
	BUPzLfsnXIf7q7M8xnMRw8WMktChvAGavXNl5Lxr1d3pqiin89ISkABnbwBwNyJQiSVZ+bOKY3f
	rx3mcc7wFbVvRKzRcVGUWm2iZxGC+YgpIM3ru4r8bypzXsbUmEGKroU7zmru/rQ==
X-Gm-Gg: AZFdTZfT3Mby0+WjmaMx9WiNlmDyC2bB8h1wLVwXcIpmDOZE5Mi65TXYCS2gU4Tw9R6
	cPR8ezVBgMXV5DqEemrUumolgsKNxXIpjyo5tdFd8uEktYmA2hjISaScLDiuduHX52c+/SF8uhn
	mT22a/PpgeZN8fm61WQ4ll+otbUv+SU9RJqaxYxH0UkeGeGj4MVbuRNJ4NvISm+yX3vAzU4gvEZ
	7shIiX5sXYHCloZiScpmUQoeutiDVWAxb6zITUhtofdlkJhp65xQAmn1YV+tOc8dxLJojHF9ob/
	qv8i1DuHxDQdLMwNBcuC61gk27yDMyujUwCxILQTWR1/r74hpCuu+161dwyzBS/+Uofc8ECGcXo
	JmTYwX4P+02eSMiqQhVjAMUZN8cTw3F++sVlLOweijGiCBldfwm2ucXGkoIQhIEsGa8W2eEM734
	Jhu/j1uw6UcGCyUJ/cxJrD/3e6EodVj8uJD14laOs=
X-Received: by 2002:a05:600c:540e:b0:4bc:1d27:6912 with SMTP id 5b1f17b1804b1-4bc34d95d1amr117358725e9.34.1797249263007;
        Mon, 14 Dec 2026 03:54:23 -0800 (PST)
X-Received: by 2002:a05:600c:540e:b0:4bc:1d27:6912 with SMTP id 5b1f17b1804b1-4bc34d95d1amr117358175e9.34.1797249262487;
        Mon, 14 Dec 2026 03:54:22 -0800 (PST)
Received: from localhost (62-151-111-63.jazzfree.ya.com. [62.151.111.63])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64d261266sm10289425f8f.46.2026.12.14.03.54.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 03:54:21 -0800 (PST)
From: Javier Martinez Canillas <javierm@redhat.com>
To: Mikhail Rudenko <xyzzy@yandex-team.ru>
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
In-Reply-To: <86pkv484q5.fsf@yandex-team.ru>
References: <20261210-efi-earlycon-v3-0-126a3425417c@yandex-team.ru>
 <20261210-efi-earlycon-v3-2-126a3425417c@yandex-team.ru>
 <xlv1wlpcnn2d.fsf@fmartine-thinkpadx1carbongen12.rmtes.csb>
 <86pkv484q5.fsf@yandex-team.ru>
Date: Mon, 14 Dec 2026 12:54:21 +0100
Message-ID: <xlv1qzfknklu.fsf@fmartine-thinkpadx1carbongen12.rmtes.csb>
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

> On 2026-12-14 at 12:01 +01, Javier Martinez Canillas <javierm@redhat.com> wrote:
>
>> Mikhail Rudenko <xyzzy@yandex-team.ru> writes:
>>
>>> efifb and simplefb acquire their framebuffer apertures after mapping the
>>> framebuffer. Move acquisition ahead of mapping, so each driver claims
>>> the range before accessing it.
>>>
>>> Also check the framebuffer size against the memory resource before
>>> simpledrm acquires the aperture.
>>>
>>
>> I think is better if you split the simpledrm change as a separate patch.
>> Usually Helge merge the fbdev patches and the simpledrm change will go
>> through drm-misc.
>
> Yes, will do it in v4 soon. Should I keep your Acked-by on both resulting
> patches (that will be simple mechanical split, no functional change)?
>

Sure, fine by me.

-- 
Best regards,

Javier Martinez Canillas
Core Platforms
Red Hat
