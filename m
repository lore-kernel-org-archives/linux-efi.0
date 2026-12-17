Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797535439;
	b=bCSMh8RLYSyGRzWHQ102S8Iw72KQBvztWcZwAqmPGtSXZOdu/swM/ofKj6CeM6sAR/JV
	 +j5DGcmahWFgIzf7SnZiR4/hbjI3IsLA9IYculDHPZGy88LIsCDAsY6ISYKRSNy9HE+5A
	 IB7pFE3Lr6N5pjls2aNOEXl4QpZcjFF0M3Elm1jIbWT5yleJ8BnDFgC2UMUDqiLywio35
	 0iKtAYk76GPp/X3W3PyeRpSeFWm++5JHoibqrssHqbBCT0PVp0ZpcyVejVXSm4RdY7iE5
	 9/Xdn5KiVPfxZoPfIaca43GNlHMthwbCrLkubqC5+ajGD4dmFZ8pe3SmEw1BFHielcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797535439;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=fWprkjuG50Gy3AOdo5xQ/QYRIwe1opZYI+bWVc1VIZc=;
	b=fITziyvEu1Uws5e1QvCvhlYm6gNooKw97Q9x2rWVCwiqyZTaBrQQ2rpwKCJ/Eq/1K4vr
	 5Cpq6Q8/Ql/wlDX6DiYVYgc3D/5G/RgFMYH6q0fdf3FwhjM951bGaSVfP+wy3QMcjPaW7
	 V8l+2jOvYcfbZ2bTFenUhNn1PrYA3iHDsW17ZCPy0GwF7aPPyyRjHckR951Jj6A9i/rcd
	 KG3Qo4wv6Jrds1vb+8s2LtKElv6TiLTSArASPtdyJmxwUaJNSyrZ7NI04aq0qABYBG9Cq
	 zA9JtJBuYF3M5jqDDsGOIboByhj3+3mh1nDmJuRnH9Csn80J2pDb8nUyDQseEolnr5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=MYvXoHAC;
	arc=none smtp.remote-ip=209.85.216.71
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF8CB606A323
	for <linux-efi@vger.kernel.org>; Thu, 17 Dec 2026 19:23:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF8CB606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=MYvXoHAC
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b92ffca1d0so1035028a91.1
        for <linux-efi@vger.kernel.org>; Thu, 17 Dec 2026 11:23:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797535438; x=1798140238; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fWprkjuG50Gy3AOdo5xQ/QYRIwe1opZYI+bWVc1VIZc=;
        b=MYvXoHACVVGNPFdeVqGV8SD5KVUFUypUwbvthZjCFs2yVkBfdNgzzkh1c0rsRnqcin
         Um7alO1aAN9kmPHCqt4huWrJ2FNlJ2ByCWnoCZXXgKJwZCDzsr0IxQKyj+TFZU5t0VwW
         xE74Cqu67z8eceZw4CVw8NzyumGfqmaXlCEvnKkGT+ZMrzOzUlyONHw1NlhSZBTRMrpT
         EhfgaklkeLJyjaNFXzvsj5fT1TP0UZ+dI7z7zaWbB7kVKkrdHicQqcfCZQzyyqHGIDYj
         c1UhPetZAKkgnZ8jTkyJIbD7oWok7gntTjjzr+8w5N52m4Fg/8H4RoGd1FZfwJYghpqV
         UW9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797535438; x=1798140238;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fWprkjuG50Gy3AOdo5xQ/QYRIwe1opZYI+bWVc1VIZc=;
        b=dWpinUI7HSW560Q3LojX6anMpNhv3KZW+aw80PYBcUIxlM7Top5k29RYlQIpPAlmed
         5SPwVummMcFB3YTTiXuK6J1qmB3djmf894s0MWpf+igWjkT5m5tiIQxHNrspN6IAdP1g
         y/2tuq4zVQ6EEhavobM16hRKcIbyz4KE434IQxF2vlochGKZ3HFMgHPDpDZttFUE6V1q
         Nh11y8jXf4Jp45R6ESk3xxTYOsHenCsb1LgyscESWm6lGsRCTNHu+ygtqRk2P6Ok3kvP
         G4wfeCTkWZIX9HY6SX5Tq13/tlWlHZ2syhLZ1iSXldl8CaIAC84zPuGjrJEfMJmHUNfo
         yqoA==
X-Forwarded-Encrypted: i=1; AL+hErEoEWAwcYjt7hcfYtr6z7WRUOT5mB4N9BF6KfbjgssJeY/NQu9hBynbv+iYP93PuxxJMRoO60xnc5o=@vger.kernel.org
X-Gm-Message-State: AB4q+uH0PxfktJp3jBKMhx4cKLrQj9jdjcqbYO2vsSV1ULvKVD2FLW+E
	9Elkt4IrJZOguJRC9Pm8BUCulpkzaIB4oRv76rA4JNfRfAoekzaJJOxGxKJURDStTUVS6gJnTuA
	r+oLxdGKI8+1bQECt9SVW9YuoGvgDLb4lQg==
X-Received: from pjblb6.prod.google.com ([2002:a17:90b:4a46:b0:3b4:f698:72c4])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:48d0:b0:3b4:393:452a with SMTP id 98e67ed59e1d1-3b9701fbfdamr1807982a91.23.1797535437846;
 Thu, 17 Dec 2026 11:23:57 -0800 (PST)
Date: Thu, 17 Dec 2026 19:23:57 +0000
In-Reply-To: <20261214082234.52772-1-zhugl3@xiaopeng.com>
X-Mailing-List: linux-efi@vger.kernel.org
List-Id: <linux-efi.vger.kernel.org>
List-Post: <mailto:linux-efi@vger.kernel.org>
List-Help: <mailto:linux-efi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-efi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-efi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-efi+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261211101645.1859675-1-zhugl3@xiaopeng.com> <20261214082234.52772-1-zhugl3@xiaopeng.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261217192357.1498036-1-rathodpriyank@google.com>
Subject: Re: [PATCH v2] efi/cper: check the context information record before
 its size is used
From: Priyank Rathod <rathodpriyank@google.com>
To: Guanglei Zhu <zhugl3@xiaopeng.com>, Liu Weibin <liuwb@xiaopeng.com>
Cc: Ard Biesheuvel <ardb@kernel.org>, linux-efi@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hey Guanglei and Weibin,

On Mon, 14 Dec 2026 16:22:34 +0800, Guanglei Zhu wrote:
> From: Liu Weibin <liuwb@xiaopeng.com>
>
> cper_print_proc_arm() walks the context information records of a
> processor error section and takes the size of each one from the record

Good catch on reading ctx_info->size past short ARM CPER sections. One
issue in v2: size is still a signed int, so for large len (>=
0x7ffffff8) ALIGN(sizeof(*ctx_info) + ctx_info->size, 16) can wrap to
INT_MIN and bypass `if (len < size)`. Using size_t size and collapsing
the two adjacent checks into a single ALIGN(sizeof(*ctx_info), 16) /
ALIGN_DOWN(len, 16) check would close that and drop the duplicate
error block.

Thanks,
Priyank
