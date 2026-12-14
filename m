Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797246082;
	b=mOlVhKCWfyv3cwQV1TFhgRNSNZTxkV/9KMhL6aS811/BrKzMPKvUDPzy68FJSykvRcXp
	 qp09EZxeOggLYiwS2fpZU9MJblh0AFTQGklPIqCOo7HIpHR6MfDpZ55Nr5/2cCL6Srwms
	 lD3IBphAfJQ08m0V6Bmd4N8usn2mX/aq/AJYOkduQ6/0vZwdl1PRjC/5/bdXJWYBcYofC
	 M611+gVBL7Tbq+xqKzCLHPeIv4VfTMKyLZQutru4qZ9MfhSChQFz2YtCzaBueJ/2Einr7
	 Tm2fA1c6EHQRRrob5IJiLIhSfOvGtq0VesCeO9ptY1iIGIUGXjrR0oNaushCBSfZHDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797246082;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:In-Reply-To:References:Date:Message-ID:MIME-Version:
	 Content-Type;
	bh=LbjqvYj0w9lx3cCk2MDSd2v9nPwbC1K3DVefjd/Qif0=;
	b=NbB3kEWClOODJxl240jkCr31XwaCzvtivoF3LcDjBZP0+NCnG+YMFdvd3uCD54v/m8Nl
	 3K0l443tIVxbmKMz/FQE8nZo6RB+BVTYD+CqV+t4YBbEwYl3R01jqq6kIfzqvpg0IdYwA
	 zNK56ebOyFaS80vIhjNVogZ9WlMmExx0Hx67FlQekWx8sOyQG8wpk7eQzQCXucDDNQoJE
	 1TrdBZrkndLCHsXLMYalQZSobyod7dVr9pt0VnEKwMfHE9yr+t1GsvWG3eZeC+RSfk4v9
	 Mg8Ii5bJVH86ZMkgjkBiiQwMD7PNLrPEpGBYjhVMgL/gSkQy+nvGzmwLRJJQnJ2oGmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="W/zKxHZk";
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=PBOt9aZn;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60899606A31D
	for <linux-efi@vger.kernel.org>; Mon, 14 Dec 2026 11:01:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60899606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=W/zKxHZk;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=PBOt9aZn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797246081;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=LbjqvYj0w9lx3cCk2MDSd2v9nPwbC1K3DVefjd/Qif0=;
	b=W/zKxHZk+X4v3BRNTkATFCaZc8uJQ4Qu9H9aODTO0Lt+ptYJar0ncCwS02abomCJ2LghSB
	RpjfXxCLic/MHWZdlxGFU/o+qfS/2GDT4oteQ1QSmbpCbyAWjoOv2JppwRhi6Ky9jLMc+z
	+Knf90ukie39X7YV0TEWecOszknPu7k=
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com
 [209.85.128.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-139-Noawwi40PPuCJFGKah-pBg-1; Mon, 14 Dec 2026 11:01:19 +0000
X-MC-Unique: Noawwi40PPuCJFGKah-pBg-1
X-Mimecast-MFC-AGG-ID: Noawwi40PPuCJFGKah-pBg_1797246078
Received: by mail-wm1-f69.google.com with SMTP id 5b1f17b1804b1-4bc3441999fso16196355e9.0
        for <linux-efi@vger.kernel.org>; Mon, 14 Dec 2026 03:01:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797246078; x=1797850878; darn=vger.kernel.org;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LbjqvYj0w9lx3cCk2MDSd2v9nPwbC1K3DVefjd/Qif0=;
        b=PBOt9aZnKj/08UzZNJgXchXLyd1LHXKyiaIizZU7dlW5Xj7fcCwfdqdq/fTEYOGX8z
         +d+geV39Dz2jlvC+drKxgntnXidU+ok5FlCowpIflcPgEoAwF7XEC6UxqIB26/5tIYk1
         WBrqW4BTbTy8W/yeY9UDyXL4VFg4GuJrFqKtTXAQBP6BmewE91jM/tNS5sdwrB+N4qaC
         0NJw23ibuxiA7Dhmm2b0qfT1c639vbMtw5zOf7nR/WsOkrwOUXj6gtgMMG95gcNWd8Fn
         MJBBRoSsI3N8qyfY4JcGMfk2l0MZpZ3MtFUlfJqwj8VkGkEg6jiEyYffEhe7axZaFfdH
         A3MA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797246078; x=1797850878;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=LbjqvYj0w9lx3cCk2MDSd2v9nPwbC1K3DVefjd/Qif0=;
        b=g/bCm/0SDL6+wWwpOCgAmDeJ/lM+isP6dDFtB13qnRFahMQpmfoq1ZnLqJ3Xe/Jw91
         FtNW+6CYFNtigZQqGqlHB2crjP6YlpFPgxB4+9QbwekNBUDzc5tiwBJ1WcwEn81I8z3H
         CwOvNND87LfMdARakT/Tk34U/uDAo3LKawV62zmaTkDxRb08gHjxqvqLlc9effhhWn1P
         NcuevGBYQDZ3i/iXRDWGKAfNHXz/lAeRQPqZe5VmBtI2U18dyLSX4UibxJFuxeq1PkCB
         pbvtjQDhRP+pDlk72UF3t5qJQJDUkP44siCX92oA3SdKD/v1px9WX5O6+3Z+o1ejxuNX
         AVbw==
X-Gm-Message-State: APuU4Z+GfJ2pdLCU32KCq2LO02p7z2P61EPXxrNdxuEuNRrfREUr/rLx
	/TThGbpy0uozlEgBwVCKkntauozoT1rkWb3ENxA6jwho5yRnFXHFdTCsxq6g4snpQUAnvozB0N3
	SuiEtJe5KoKzOksHRX2RFEmPoPRD6zuZI0+3gvJ9clxqjn3OIZllfxZCifBnTTQ==
X-Gm-Gg: AZFdTZcVLJ4/pMoF7eh4U8sufQ75d3vlf5ats+BZtUXHhREItLfZELcC5p8WqZsThTT
	3U/agZpyXkzM6qNVufMfOzZAJ1m/73uJKqepRpoULjQnAoosZRxSssr2AMvuTQM2tPng5qbMZjj
	qJ59xDoXZhsPWYZ8nYhaunOIPaZY8+XJzYXn7rSs4Eo9uS0skqQ0nYBDBNdo7wyDlnqDtZkTUWP
	gIbIO71dYsQ5dtj7n4NJVCJyhfTjQuon7BDMBfGD/GOAslMZyH/xM4Jk4CZYOWOK4FGHUKjTOL+
	U7WOC+4D0JWLK5gDupjMJo88gU1E/VicoJNjRYqu36IdXKEWdOpq43x/kYkGqm1+Xj+nWsI1f0b
	iN6Bb+shOTzJi4m4QDuDPX5Q2/G+BktXBkdkbedF2dai998/9/iBlLX07r63uQVy+IrsITVq2N2
	we3A/gZmbZDbQST+N31tU6pPDevp6XCyytxuc3bFg=
X-Received: by 2002:a05:600c:c4a7:b0:4bd:7fd6:e23d with SMTP id 5b1f17b1804b1-4bd7fd6e387mr64761425e9.4.1797246077814;
        Mon, 14 Dec 2026 03:01:17 -0800 (PST)
X-Received: by 2002:a05:600c:c4a7:b0:4bd:7fd6:e23d with SMTP id 5b1f17b1804b1-4bd7fd6e387mr64760755e9.4.1797246077101;
        Mon, 14 Dec 2026 03:01:17 -0800 (PST)
Received: from localhost (62-151-111-63.jazzfree.ya.com. [62.151.111.63])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc393c6576sm83056045e9.0.2026.12.14.03.01.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 03:01:15 -0800 (PST)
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
Subject: Re: [PATCH v3 2/3] video: acquire firmware framebuffer apertures
 before mapping
In-Reply-To: <20261210-efi-earlycon-v3-2-126a3425417c@yandex-team.ru>
References: <20261210-efi-earlycon-v3-0-126a3425417c@yandex-team.ru>
 <20261210-efi-earlycon-v3-2-126a3425417c@yandex-team.ru>
Date: Mon, 14 Dec 2026 12:01:14 +0100
Message-ID: <xlv1wlpcnn2d.fsf@fmartine-thinkpadx1carbongen12.rmtes.csb>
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

> efifb and simplefb acquire their framebuffer apertures after mapping the
> framebuffer. Move acquisition ahead of mapping, so each driver claims
> the range before accessing it.
>
> Also check the framebuffer size against the memory resource before
> simpledrm acquires the aperture.
>

I think is better if you split the simpledrm change as a separate patch.
Usually Helge merge the fbdev patches and the simpledrm change will go
through drm-misc.

> Signed-off-by: Mikhail Rudenko <xyzzy@yandex-team.ru>
> ---

Acked-by: Javier Martinez Canillas <javierm@redhat.com>

-- 
Best regards,

Javier Martinez Canillas
Core Platforms
Red Hat
