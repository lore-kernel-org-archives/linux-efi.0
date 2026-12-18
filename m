Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797618490;
	b=sQB7OA3e5RMxUrbinC11m7J0vUvYMwwLDwnrlD5BukjfXz+dOyof/Yi8jvrRASFnS/6r
	 nGvTsWD9UrTukPai4blzHd0ulyt2XZZr03WpmlBp+TjZIMQQ48Z1vOoPNDKpBP2FrlfWH
	 vhwZNjqIkEATq5UJsE43Nv7Oksohfg2icjJ2K5220ztJWHzwHnY8mY7ix38rw12q85eBu
	 ERzex879WbwlGUu8Mv2xiUCvrKqnpYCVOhXbfTdZtjnsadQK5JI6fUbDuGtrEeqcKHCkY
	 ApR4OH4QvzF7yAmVIPuyIwC8C13I3hZ5fcXsbLpyNPwX2s0E5cc5I3DCS1JTXQHMagg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797618490;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=633Dtm5AD+qDT2YV0B6BtY8obrGV4wAP1+ofLXDAwVg=;
	b=AQbi25J8rL7zZd2qwUZ0/KfxA+YV5wBzb4j30b8wMR/77g1exHni434BJ7GrVuTG5xjJ
	 WjRhj/WrW2oN4TpqtH1mEUNLrM0iaKy/U74uYtA455RkwpasylWK5JCq2TYg5QzCK181S
	 QqlBKpId9HYCX2o09ovTlTbcjMhct9EGiXO1S0Kmk2NwdtadG4riwVF6qr/UmrZTv9Usp
	 q9vX5O8PnMuWmhQMBBUAM2SsIF80xRAgfPsdmJgGN5avHDXPTkYduu0qzj4dtj1j1BmOJ
	 A8NiYG74DWKlFSAXGYvwTLIbDlgeTU2wgqQTYebNqjt+Lfsdy8tzDyPaXEYzTVJ748g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=FFRQfkfE;
	arc=none smtp.remote-ip=209.85.216.72
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EAF2606A698
	for <linux-efi@vger.kernel.org>; Fri, 18 Dec 2026 18:28:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3EAF2606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=FFRQfkfE
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b99151950fso1315909a91.2
        for <linux-efi@vger.kernel.org>; Fri, 18 Dec 2026 10:28:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797618489; x=1798223289; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=633Dtm5AD+qDT2YV0B6BtY8obrGV4wAP1+ofLXDAwVg=;
        b=FFRQfkfEi/L2iVOVKoDKyGgYwxnFK5qBTHDnkBBWKrBokL9yBwn1EhuW7s15yX7Rto
         TkBwuxfAldffp2wlo+2g3bdSZfFLrkkwqw1w4VOlTBZ8JTwr1tOn3fOhY1r0DfCGwsLI
         VPjMdxAz/oSrzwXy4ntGUfxST2nlcyMqFZfdIwd+KWzGauBu/uSb41B1jxVsfqXiu5dJ
         dGSK2lHpvMO8oYU0SK3hmhHoNeOFyWW27OVflZa9ShLNAIFkSDCG+t9cxpcQBcl2vWhV
         JdJ7HBgbYnt1pvZ1er1Ih2vNAySgMj2DW6ZsQnEQJOJGlkgC4W7a/HQ0KHlWjzlwxjxs
         DHIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797618489; x=1798223289;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=633Dtm5AD+qDT2YV0B6BtY8obrGV4wAP1+ofLXDAwVg=;
        b=s8YYbDWPX6E2d1jBCQ15ZtMRsCvsl44uQ8/ULb3nmv38JOyoZIKxS463vZ7A6KDEjL
         S1Fmtywl+vKsDvEID75HN1IdJGicAWC1jAh16wyvBSZJz3HFNiAZm1BGI+Pt1SrFmYP0
         SYzI4YWtQB6iQE/sVpcCx6E+Lm4/naeLtXg8VvLHLJYmmi6wLMXipqcxQllfGc9kM9em
         WMC/6KEycIgdVveI7OUJ5pROLAZiIawvXBWdq/A+2b34FPwSzdhb/wIAkllUUibb/s2K
         0H1gE5g6kZdUw9zjC6sSJiSn3HhLM9EuXZ1ewznwKKKfoGAgFgoDVM5QdHmM/QvhbHxE
         CqNA==
X-Forwarded-Encrypted: i=1; AL+hErGDEt1gjCvjwyn2BjueDbrvZhZsUkAP9z5R0/AH8l+sFq0o9EAOEXGVlKsuiZnDuyRI0u65+QFStjc=@vger.kernel.org
X-Gm-Message-State: AB4q+uElKVb56gJkNVYXNuqVBSiYAcNKvuCQAp+A+iXIyo8k7DY3efx+
	cEUkCtfIDlJI0pMqrXPsue0SFK4KK6g/W3TvQWNg6KWX8MfmLh65Pk472qrbTk7FnFb+6fZBQze
	hZdqqfAx810Q09rGxKcczzgPfJrTPKPCOcA==
X-Received: from pfnj22.prod.google.com ([2002:aa7:83d6:0:b0:8bb:1b05:dd2a])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:3987:b0:3b5:a3:442c with SMTP id 98e67ed59e1d1-3b98f6b6b0amr2976682a91.48.1797618489407;
 Fri, 18 Dec 2026 10:28:09 -0800 (PST)
Date: Fri, 18 Dec 2026 18:28:03 +0000
In-Reply-To: <20261212-efi-runtime-timeout-v2-1-3c0bfb283d85@meta.com>
X-Mailing-List: linux-efi@vger.kernel.org
List-Id: <linux-efi.vger.kernel.org>
List-Post: <mailto:linux-efi@vger.kernel.org>
List-Help: <mailto:linux-efi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-efi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-efi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-efi+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261212-efi-runtime-timeout-v2-1-3c0bfb283d85@meta.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261218182804.2255233-1-rathodpriyank@google.com>
Subject: Re: [PATCH v2] efi: Make the runtime service timeout configurable
From: Priyank Rathod <rathodpriyank@google.com>
To: Atish Patra <atish.patra@linux.dev>
Cc: Ard Biesheuvel <ardb@kernel.org>, Ilias Apalodimas <ilias.apalodimas@linaro.org>, 
	Breno Leitao <leitao@debian.org>, Yeoreum Yun <yeoreum.yun@arm.com>, linux-kernel@vger.kernel.org, 
	linux-efi@vger.kernel.org, Atish Patra <atishp@meta.com>
Content-Type: text/plain; charset="UTF-8"

Hey Atish,

Two things to look at in v2:

1. In runtime_timeout_store(), clamping `secs <= MAX_SCHEDULE_TIMEOUT / HZ`
   lets userspace write values above `MAX_JIFFY_OFFSET / HZ` without
   hitting `MAX_SCHEDULE_TIMEOUT`. When passed to
   wait_for_completion_timeout() -> schedule_timeout(), calc_wheel_index()
   sees `(long)(expires - clk) < 0` and expires the timer on the next
   tick, while `do_wait_for_common()` loops and keeps re-arming it.
   Bounding non-zero inputs to `MAX_JIFFY_OFFSET / HZ` (or a tighter cap)
   avoids that.

2. Because wait_for_completion_timeout() sleeps in TASK_UNINTERRUPTIBLE,
   raising the timeout past CONFIG_DEFAULT_HUNG_TASK_TIMEOUT (120s) or
   writing 0 will trigger hung-task warnings (or panics with
   hung_task_panic) if a runtime call actually stalls.

Thanks,
Priyank
