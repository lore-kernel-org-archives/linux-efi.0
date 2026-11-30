Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796036852;
	b=SyJ9q2jxdLnP9sVnOl7zisLcb+bB+0Bgbxoj+OZIp6HqN50brpT6ix790JkhafjyppMD
	 PEdI03or90ye6ZmPYb84Zk3UwXBUApZXeJYvdr9N79+qfugMpn1QBFM6gAyLf+vaVLF+z
	 ZAsaBi5zPa2Qo/BBePCSZTlAjRm7b1+iPN4No8ew7iEnClg71i/FuxP7amaKU9f47jU2q
	 Zys0l7h3KK83YEJqP0w3XJHJH+FldyIP4paTJv7Ow+TVLfNW7XjB9uTrOy9vAP3uhMoNe
	 6GtOcMOG8gpNTxzfALgPPuPVkiShW5f3MpMOhLZJzbVaNQtT48/KlOxgUTbqKdKUw9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796036852;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=hn2oBzoa6hweM/B1RRLvaFDxqDHaionK4om2KQ7hPcs=;
	b=gZ0+gkBOtJRUzXXN6hEh2gIMYCFXbQEKnZgQl1oaPsFX48yzGlQ9Wz1NhKQRI4gIqhJy
	 5iGhD75EGBGGFaPDnzdmtqujjlifCpM1/FWzEJYEXamsJcDHj1Hz55QFTQ2K8YvvryqJV
	 71/1mfVMWcj9EDiVHjf+wNCUM9Phvnc9Kumc9gh0FWe5yRMa2eXSibH1rMA1LKSR39upU
	 HWtVh/FL/BE0IuCeB6bsPnsUsL0SB68ZXu9VzxXUNckmTJFGCVITlOd9q8kkqoTWFTTfk
	 ja+KsJzTkt7eV68E1fJG4tFT/vzZdY5FSZizvri/ozd2KmzeN5DnMAlBCO/tXcQtKuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--aliceryhl.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="WHh/65oL";
	arc=none smtp.remote-ip=209.85.218.70
Received: from mail-ej1-f70.google.com (mail-ej1-f70.google.com [209.85.218.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52D84606A320
	for <linux-efi@vger.kernel.org>; Mon, 30 Nov 2026 11:07:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52D84606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--aliceryhl.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=WHh/65oL
Received: by mail-ej1-f70.google.com with SMTP id a640c23a62f3a-c50c9af44d6so975438266b.1
        for <linux-efi@vger.kernel.org>; Mon, 30 Nov 2026 03:07:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796036851; x=1796641651; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hn2oBzoa6hweM/B1RRLvaFDxqDHaionK4om2KQ7hPcs=;
        b=WHh/65oL9w1J7ahKOCqLsooVCteEc4Aa3qvFcY2z6tqTmvYm4jWxAaWZ9xwO73auVH
         2ojc7dYUHbm0Vm19AXNgyMbDcQ3RLEcKZy4I4V8D0HDqgip95ktVtSvLDwm1ly9HKrza
         ZmB+k8NQW6iIjdNr4gmA/UkaTyBN0FA9aTBtshn8i1pOglsaZZiGPvgWPNOPqv+PtXxU
         2uONgkvAF3+DttLtgK7iaH28AHZ8XwBNv96aoElQ4QNwUtSkrmaqonh4DxjSgYtTImry
         ZGp6zm/cqCE4kowa6xOUI5sqSmLUNXELQ5PWAFqYeCqws4rn+JOoc+jEmlSutxx3oXi/
         npow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796036851; x=1796641651;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hn2oBzoa6hweM/B1RRLvaFDxqDHaionK4om2KQ7hPcs=;
        b=HFLcyiKNBtrwcNESau+qNf6cKuta5VyC1A4lLZKTKQhCF7/8kuudjWEMiRprtVMyfY
         5eI2FzzAW8X2lPXeWK5exi6e6oqEQod8duxOqKXrE6iXL9xhmotgqNP7nQS4IkF+3Fkp
         zK2zsCdNlMNSyL6Qj+qCDNx7zFAdXmBU5VuR2auYG5k8wFVweaRTctxW4AaIDu+0B30Z
         +YLnOd/5Rtg8gCGUX9uaHRXutYCtRPMy98o1VJ+7bexK1Oa+VX3tvYzWdgED6AKAUvHr
         E8aCfmdy2GFeHm+5W1m4tEvXAhiicl+bEjJcKj/7Q4/pYX4elSbyV7GT3dhWEVYJWfXH
         tHyQ==
X-Forwarded-Encrypted: i=1; AL+hErHT68fSDVFp6jI1OFvj7/2B1F3ENO0Yr3heBkRLxsBjRx4pRaX3PEqFH45eTbAHwY8txKj9LcoR+OI=@vger.kernel.org
X-Gm-Message-State: APuU4Z9IT1FygtwbmlhRMtLahfIRKZp7FDwgwAswkjYv+4dwfHf/CROx
	7ylJeeHT/zlhXECRUBOIPo+sB7l4y2YPZ1lphuWf9KAGsOsM6nMEKu7WqQslOiIbnbj2tkd+KR9
	nWnuDRZkwUcLq8Jf0nw==
X-Received: from wrva18.prod.google.com ([2002:a5d:5712:0:b0:4b8:5e5b:92ea])
 (user=aliceryhl job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:907:c0a:b0:c51:5589:31dd with SMTP id a640c23a62f3a-c5155898474mr2484523666b.22.1796036850459;
 Mon, 30 Nov 2026 03:07:30 -0800 (PST)
Date: Mon, 30 Nov 2026 11:07:29 +0000
In-Reply-To: <20261123171042.62348-2-ardb@kernel.org>
X-Mailing-List: linux-efi@vger.kernel.org
List-Id: <linux-efi.vger.kernel.org>
List-Post: <mailto:linux-efi@vger.kernel.org>
List-Help: <mailto:linux-efi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-efi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-efi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-efi+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261123171042.62348-2-ardb@kernel.org>
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
Message-ID: <20261130110729.3387838-1-aliceryhl@google.com>
Subject: Re: [PATCH] rust: Omit visibility pragma when calling bindgen
From: Alice Ryhl <aliceryhl@google.com>
To: Ard Biesheuvel <ardb@kernel.org>
Cc: Alice Ryhl <aliceryhl@google.com>, rust-for-linux@vger.kernel.org, 
	linux-efi@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Mon, Nov 23, 2026 at 06:10:43PM +0100, Ard Biesheuvel wrote:
> bindgen is used to create Rust FFI definitions from Linux kernel
> headers, so that Rust code can call into C code.
>
> bindgen is a generic tool that is typically used on C library headers in
> user space, where hidden ELF symbols are never part of the public
> library API, and therefore ignored.
>
> The situation in the kernel is different: hidden visibility is used when
> using PIC codegen, to force the compiler to omit GOT slots for
> references to symbols with global linkage (and to allow the "i" inline
> asm constraint to be used with global objects).
>
> So withhold the #pragma when __BINDGEN__ is defined, so that bindgen
> does not disregard the kernel's hidden symbols.
>
> Signed-off-by: Ard Biesheuvel <ardb@kernel.org>

Tested-by: Alice Ryhl <aliceryhl@google.com>
