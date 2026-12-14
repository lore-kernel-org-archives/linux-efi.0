Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797245726;
	b=Y/hAplqc8F1uI02mXzOZqSrZrTtnVS0OENjZyoCKj8S98hYtwvnJaIBJ62t0s2Cn4EsD
	 xR9Su6Jws51qAWmTJxfEp44+2bBeAuK98kjniaGeO6XwSLssmoTO0irNGHdALmIJKT2tP
	 AEun1PHeQO24NyEy43HX7rEH30pA2J8CcBVB1gDlq+kXITJiE7gs+OVN+saYn0fjl68TD
	 kMRVx2XyY2vxQ9tqpyWXaPoFcCuKwZLSr1sdIz0yo9In8E6Eg5YX4h6U/PfAoz7V5akr5
	 Ihyu3ShgBGOUADf4HW3aoBMhoipseE2mPNzpXToF1LZqRR0/cIx9z7Wd9wzDkTmo5qA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797245726;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:In-Reply-To:References:Date:Message-ID:MIME-Version:
	 Content-Type;
	bh=E7U6umjpvvTkig2nbLlc7WeSgf2yRdVxWkGuAnmhURw=;
	b=bcqoZ4K4CGzmLVolOYgzlKp7/l7pqVWCE+E7CdbG99JBPmWJ2VfIisyGVyTZCIyc95AN
	 I9JnrMvBflBmRT9o1BKxRE7C92FMwOjBhGNPLtY6dN803mFaDWaoIH06tVWMauMJj4yK7
	 uE3N8vGsdh45IKmIuOrUWmVPod+PLeIp712tJRv5E6MfHBQsiaINt4xDXsxqT9K+4pVbn
	 oSrzZ2Gj5A1+7+3VNXoK6pb9PTcYDm4kjRDaoU2pjKn7+ty7y6EzXxVFEwP0ziS/2R2gr
	 JX6xMJT5vFHx0pB+YmLcZM6r01xCSDpu8S6NtWmdNKPGFi/xibx/t3Bj+u81O7FLU5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=NFlOO8cQ;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=lOcgb0kt;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E1F1606A339
	for <linux-efi@vger.kernel.org>; Mon, 14 Dec 2026 10:55:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E1F1606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=NFlOO8cQ;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=lOcgb0kt
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797245725;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=E7U6umjpvvTkig2nbLlc7WeSgf2yRdVxWkGuAnmhURw=;
	b=NFlOO8cQy/XPlOMT+292/F8w1x1Y/jxUGd3x37ZcsGo5sPQ/2t6lGXN5k+S3otKTHibtqO
	AOpPAt484s+UDJjAq/TVULjVnQK7sbMrRUh4OT8RrAl1DJlca8wMNSyMK/Hw6Z1E+NzbEH
	haDo33lE6G3SbVmovljm3589kkRyH6w=
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com
 [209.85.128.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-561-_ZPYszFINZKvS8xd01k2HA-1; Mon, 14 Dec 2026 10:55:22 +0000
X-MC-Unique: _ZPYszFINZKvS8xd01k2HA-1
X-Mimecast-MFC-AGG-ID: _ZPYszFINZKvS8xd01k2HA_1797245721
Received: by mail-wm1-f69.google.com with SMTP id 5b1f17b1804b1-4bca7de6f4dso9906845e9.3
        for <linux-efi@vger.kernel.org>; Mon, 14 Dec 2026 02:55:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797245721; x=1797850521; darn=vger.kernel.org;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=E7U6umjpvvTkig2nbLlc7WeSgf2yRdVxWkGuAnmhURw=;
        b=lOcgb0ktvkz7SrzLFHcp20QxSEkwRN3ZpILWx6JCb4A9pt+WjdbhXUTlMmM8vKB/nj
         dkVUE5hePEjSe/4bWCTm7Jz5WKEeFWsQ/I5zGR6Ve+B95lFxHGPKacH4St4fO+Moti9V
         jMxV/2aubsviWq5HATY8tKTmbzA4ly3wWLV+ZRkioZf5w+KX+OiLMRD/GZcCsMFGzxFK
         v0xosr9UOMgbx9N7IBVhV2mQxfFV/GBs62W84Jf5U8Wxn/kYX8noMjqDy4fVdchSS+LK
         Ao+vaIFvxANt1zycxBErN1XO8gfze/3V9s+P6k7JSekhR7OJ0ZFrLO/9rActp9QTuhLq
         jR0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797245721; x=1797850521;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=E7U6umjpvvTkig2nbLlc7WeSgf2yRdVxWkGuAnmhURw=;
        b=tcrwcyyc7Vm8oYxKEP4ZOcD7fQQhJIE6OMwlRVRh2gka5OwsAEUFp2ZSc7rgHy6X2N
         9wBzgpy84x+5aw9ra0Xz9WbhYAhP4h14XBTv5SWlGYd1b7FtWoc6knK1xLwRf/cPHq1s
         4pLJ5lc0qu8Ng69WBvDy89Z//CO9a9Oxg9wZr4M3M2/JRzyyoroan8gxymI5U0QRyxxP
         2ZPQWnoJnG4E++HW4pyMoi++i7gwGt7mx+wY9osuF2PIUD/riF4MiDzWuU/sccgXAOc5
         9FbYiLU329vy+L19du+WhfVY7klSe0hA9434X0apSxq653T6CaE3xmO455gktCymqZCP
         yYwQ==
X-Gm-Message-State: APuU4Z9CPDKqLlwJci4QOYdoePvG38H74EX3zw9MyYRh9OrGL62zyaR6
	Cc0eEhD8q2oerrjksy9qV7oYFjLk0LysLG3CbCJHEcTLR6/jvRmW85bogeq8gB3lIvDdr4dqyUw
	XH8gbNlZo3VdwxnU1OoSW6xOBrr1cPhbJTtgalpf1o+dadOejRVGbPhTt1tcBRg==
X-Gm-Gg: AZFdTZcw4EGitCjhMHb5QWu5srxV+ofZejALv7MYK3ozdmTxk2sl/godv6OykMbjCLT
	IRf/8G3A6t59dhPfG05lfBoomTJixKeIpblP4gtUpwCjz9qXJBqUV9+amHYyBEU6AVWECJ1TT9L
	8vm6FKybONiiPNiMu883OLU8vudjdzTMH8dtY7eOe8nPtJtTfmNjK7Vc9CaPOXdAGKdIse+Ctv8
	E8kVLfjcHMyYAfZ3g0J9PiMSD4czaoM/cFiwSXtea7A8UlDSpRuzN6BVUUAzziZiBYYiaYL4Dv7
	mPigQoA7pBvSdvqIZDso9/ItvHApUdf5YvW0rXMUJ86SwlxRsdQZW45COUGfTBJ01M67s+wi2LE
	J9VpubxkmHFSSf2nHcpmNKQdP3E5eIFmaOAYi7gXtLTQrL/skCVLcqcTK5qmIY8PDiR7cajvasu
	5EZu3arMtAXlnKri4cIYjljhcsr3AtFEaEZq0386E=
X-Received: by 2002:a05:600c:b8d:b0:4a1:6992:f861 with SMTP id 5b1f17b1804b1-4bc368171bdmr114331785e9.1.1797245720718;
        Mon, 14 Dec 2026 02:55:20 -0800 (PST)
X-Received: by 2002:a05:600c:b8d:b0:4a1:6992:f861 with SMTP id 5b1f17b1804b1-4bc368171bdmr114331285e9.1.1797245720258;
        Mon, 14 Dec 2026 02:55:20 -0800 (PST)
Received: from localhost (62-151-111-63.jazzfree.ya.com. [62.151.111.63])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64cc9cab3sm9417193f8f.36.2026.12.14.02.55.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 02:55:19 -0800 (PST)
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
Subject: Re: [PATCH v3 1/3] efi: earlycon: unmap framebuffer when the
 console is unregistered
In-Reply-To: <20261210-efi-earlycon-v3-1-126a3425417c@yandex-team.ru>
References: <20261210-efi-earlycon-v3-0-126a3425417c@yandex-team.ru>
 <20261210-efi-earlycon-v3-1-126a3425417c@yandex-team.ru>
Date: Mon, 14 Dec 2026 11:55:18 +0100
Message-ID: <xlv1zeu8nnc9.fsf@fmartine-thinkpadx1carbongen12.rmtes.csb>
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

Hello Mikhail,

> EFI earlycon currently unmaps its framebuffer at a late initcall only if
> the boot console has already been unregistered. With keep_bootcon, the
> console is still registered at that point, so the mapping is retained.
>
> Move the unmap to the console exit callback. This ties the mapping's
> lifetime to the console's lifetime and releases it after console writers
> have stopped.
>
> Signed-off-by: Mikhail Rudenko <xyzzy@yandex-team.ru>
> ---

Acked-by: Javier Martinez Canillas <javierm@redhat.com>

-- 
Best regards,

Javier Martinez Canillas
Core Platforms
Red Hat
