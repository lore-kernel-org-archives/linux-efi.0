Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797616583;
	b=t91kDePASP9Udm8LmzUVa5CKe1Dq/REmX5LXTVcBXjBXGb7K0te3BFFonxBAM4UjLTnj
	 yvNn0pC2pLv/R0EGXu1FcC5VP2eCYeOSxFdThtp4Ma+HhnPx2ZQ1owZ9LXOPsJjjSlbbo
	 GcBAfo57OJZBO05sKc/hyqbMCK/pH8Y9/5rWwJcUAySM99yk3XLssZdMtNYLGzT7Fb1m6
	 zYSUCcmB09thx/mpaihs2G1EYvVkcthtpdija7eLODM3RgGPTYCblVQym2gfDagn82KOa
	 BBLCVfeUstYf4cUe2/d6fguYmLOEgKyzceyM1vPTdxMOdD7vXaMbpI0iv/JTd0xxVMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797616583;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=qeRJgJLJAW5sf7hDp/PBP1zZe+cMrWVgHD7wrbe2HoY=;
	b=XLOaIgQ6G6ext42DiLKX3qRcQniz/Nayz/8hJ3Twp7TfMgwFa5GdDONz/CvMfi1nVWei
	 gC6Z7qPa6aIuiJggctOvlOOcdfsGQWRLd58VAJ492IGlQs3kFXRsleVUUoXpcoEeJGbBG
	 rwIQ7bGo/V/QCpHVEyZXxFTdXZPEF7SXZhQ84WSqT/d4P6Ke7WTCjTbPML6rkIP2JGcLz
	 5x19Os7pyRGC1w9cDnPas7oAYvk54puaDVPHP0Pf4FPJa+ppkWNeLUKfWwqjLW50G3/U0
	 omUdSRUK0vyNeu5kBvgTwfdHRBCDQ2yzrcgQgEixcCPFUgBDiWHXwkId2U5xgu/FhDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=MpWtxqk9;
	arc=none smtp.remote-ip=209.85.216.70
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2BF0606A33A
	for <linux-efi@vger.kernel.org>; Fri, 18 Dec 2026 17:56:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2BF0606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=MpWtxqk9
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b60de2726bso2790769a91.3
        for <linux-efi@vger.kernel.org>; Fri, 18 Dec 2026 09:56:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797616582; x=1798221382; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=qeRJgJLJAW5sf7hDp/PBP1zZe+cMrWVgHD7wrbe2HoY=;
        b=MpWtxqk9yUd+vOo6TOR/p1OMa7XFAO3rFHyLNQV2wanAy+x+4RFHiJ2HkcAI54GRo+
         L2NR/+8GGFFiAjbJkWhVcgGGoW8SvyOgPnNIWX06emtYIvbqFS3YITA24F0BoMyTAjiC
         NTNHnG3Ym/SwZHogKJM1fPl0nP/DYLq2R366dkLC3Oe+U+r7VvlQg4uMwp+NXsROkf1l
         WTcG/VvqhxrniG2LJ2F3wqIkj2EQaZJXrhsy/P2UEVXV8CG+SI1uOEjabaNJIsfHJZAx
         bqJRNeqH4IVp/ZZzH7xrGR5UXw+Tywz6rzazCnw64p+iGNhAefWzIhQxPcVMevwpZKfp
         0RTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797616582; x=1798221382;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qeRJgJLJAW5sf7hDp/PBP1zZe+cMrWVgHD7wrbe2HoY=;
        b=d9KVXQlmdbJdCMGxvUPdn7e4OgoY/3I+IlbdUu3Vm1FIwoKoJArX+5nciTBrbp0tCq
         pi7Du8ww5RQjCUIh6dM6t5FJkIkS3yTr0nN/StWWy3yqbqTWuXEYX9oldIbVKNaGCMyh
         jTRrsZRN3ZrXiMzWbkc9TkSYLv0IyOy0eq2CK2/i+dc13GtCWMQTRf0Lhc1rHgoJfdNS
         h1Qqwf86HqDWq6Uw5IIw1kEGEn6OA3IBbxdsAMtJWzn7M12BGEXm2D5YMOz7rdFwo+dt
         ftmrQofgrKjha/5AsL5ApaZtISZL4hnC/aw8EktZkQimL0Cjv9qk98Fs7T5S4afsDsrO
         8tmg==
X-Forwarded-Encrypted: i=1; AL+hErHw5i6PWpMGGnjA96D5DRZliM+o6hnACCOsf+nKiygYZfJ4phR/AvQ6/gOratW6PCySdYHYul96fB0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFhy9L7WMZmCY0VwOkfjoIetRMQe/ZyJF4/pWzWVTOZSnOrUA/B
	U9KW6Mz2YZjN4sf9Ubq+guB4sgyxsj0Ny23/2npccutey8TNn3wmwwqGxcXAAetOBmyqjcj8bUB
	H5EKOTZkJpMkNYzjy9gk+vR731BluyKtVQA==
X-Received: from pjrm2.prod.google.com ([2002:a17:90a:b782:b0:3b4:ba3:17ee])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:2e49:b0:3b0:9e2c:9b57 with SMTP id 98e67ed59e1d1-3b96fe685c8mr5500058a91.4.1797616581950;
 Fri, 18 Dec 2026 09:56:21 -0800 (PST)
Date: Fri, 18 Dec 2026 17:56:19 +0000
In-Reply-To: <20261214082233.52744-1-zhugl3@xiaopeng.com>
X-Mailing-List: linux-efi@vger.kernel.org
List-Id: <linux-efi.vger.kernel.org>
List-Post: <mailto:linux-efi@vger.kernel.org>
List-Help: <mailto:linux-efi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-efi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-efi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-efi+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261211101646.1859696-1-zhugl3@xiaopeng.com> <20261214082233.52744-1-zhugl3@xiaopeng.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261218175620.1886170-1-rathodpriyank@google.com>
Subject: Re: [PATCH v2] efi: fdtparams: reject a DT parameter with an
 unexpected length
From: Priyank Rathod <rathodpriyank@google.com>
To: Guanglei Zhu <zhugl3@xiaopeng.com>, Liu Weibin <liuwb@xiaopeng.com>
Cc: Ard Biesheuvel <ardb@kernel.org>, linux-efi@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hey Guanglei and Weibin,

On Mon, 14 Dec 2026 16:22:33 +0800, Guanglei Zhu wrote:
> From: Liu Weibin <liuwb@xiaopeng.com>
>
> Refuse a property whose length is neither of the two, and report it once:
> the caller only says that a property is missing when it really is.

Looks good to me =E2=80=94 closes the OOB read for truncated/short DT
properties while keeping 4- and 8-byte encodings intact across /chosen
and /hypervisor/uefi, and v2 cleans up the misleading "Can't find
property" message.

Reviewed-by: Priyank Rathod <rathodpriyank@google.com>

Thanks,
Priyank
