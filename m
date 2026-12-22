Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797963875;
	b=uR+7dZ/qD+kcRoesiTMB4/PPPx1OyORemRpiIRk38GVLJRPrommm14Hk4Je8BjFt4j/p
	 3QxKlwUTswWx3c5vXrJtijRVCkvTLyheng6PhaPC9WIVKRquJgXccb4GBZdCX4KSEfzXd
	 /T6Ul3GZd8yDfJ1kiiEJBpctP7ckC2zlCaFHGYOt2gY2zBj4EhaPESYayM+GL7+Pd9Oko
	 TrwDwDuHigeZFxCz9UmNZKGWYOrKXik0/Liq3nQoYXrUYs+y9h2NXaZdhjhLdHod6t2dw
	 0JT1AxklYnvI+3v6x4hC1SHhKmPGV4kc8RNg3aUcfRcBADl5pD1m2jXzkT6vMdEqDQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797963875;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=g3zxM5hUt8eoj8H5Z79ZVJb/xcsg9OvZVnFxpQmnx+8=;
	b=fraxASP2OA1pxpIYy3KG3zacX1hIpRupZqNF126n+Y9O+cokpcYejBaXo1jAI/mVH4kP
	 fwwxJGEtraS3O+537ylW/Nu688omYiJ8sw/sjnEMVhK4X+o7Gs2J2GG+CzroeUyaQMP2g
	 N3uaTS9IAnvewjfhp4ua9hcGh388+6H/SeSsEMwejBS9cEc6gp1Dvi7Q9l+D/DHZMD42s
	 WTZVOCcTF5vUvqXcOXq4B7n33uqsb8JqRiXAYdE9PJCc3BiLx4Q5G07QcxJbiVbTDOUwX
	 r7AoS7AyZH5HoNRPkAAjb5HupcC+HQeYIzkXBQ6qiKIddbOL31woQh9LjBihx2/BWIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=hgN10szp;
	arc=none smtp.remote-ip=209.85.167.200
Received: from mail-oi1-f200.google.com (mail-oi1-f200.google.com [209.85.167.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE0DE606A339
	for <linux-efi@vger.kernel.org>; Tue, 22 Dec 2026 18:24:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE0DE606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=hgN10szp
Received: by mail-oi1-f200.google.com with SMTP id 5614622812f47-4c55ba309c2so1135424b6e.1
        for <linux-efi@vger.kernel.org>; Tue, 22 Dec 2026 10:24:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797963873; x=1798568673; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=g3zxM5hUt8eoj8H5Z79ZVJb/xcsg9OvZVnFxpQmnx+8=;
        b=hgN10szpnUjPLAxD6C293oONu2swYI+lanzeWGPjFSl9Cjr3qBzPCKgOXe9oiC0sJl
         +UctGQjRtIKw8gq9wtyUG1m+0g4upfvdRyA+KjPoyZtvK4faVuQpFZ/Op4PiD5RsZMTo
         A9KLWzlq7eRSW6/sFjnf5h7sdo8VMq8DFwi6XbAIx7uZdyA3vemPv4vVSs4FkomoauYq
         ngdvSKg7YP01YLvFlb5xstbVqgUy3FhH77JLTU8SJ61vPsqzFoLsWJG8RcWxqly6yS+y
         sGqxK+pTuptHK3gkOSPLZP5PRmPpCyyAgA4ZgbEPfattPMHuw5iJiNSs8qSig+JIMyIq
         sU8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797963873; x=1798568673;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=g3zxM5hUt8eoj8H5Z79ZVJb/xcsg9OvZVnFxpQmnx+8=;
        b=i7mAzo3wCxAZWB89lQqGDbKFk3yfFRYRpTolgiTciy/Pn1h7mCTSe3Esh2icrZjOKo
         r79zVyz0piTQLGa5GPp09TtDMMe1QiGl/S8TjKUNX4nEL9DSMxowwqpkhPzb1zZX2cki
         hApXTmwtyA00Zj0CAUMgOkE2tUHPIT/YDzg/EUGzdfCKuMUamzPuRcWOjNBY07kyzc+V
         eTJRWRF8+oLadiuRhFvolEmabrQxzMleYcxnaMDYRy8O6STt8aq0A4+JywGu+RqgCg4q
         BuZbO6m0F2Xymk21xJyeDsa4eL4BRQUjFPf7JAgvwaa1te6DzL0hPJir2WOIxiILW6vV
         /BTg==
X-Forwarded-Encrypted: i=1; AL+hErEaSXy1OelkjGO6aAspLkBJXtcUNsBWESMdeQ2KuXLEy6CS1Ta+qLDaIEdfkq6B8YyLVqKe0p/CBOY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFSRhkUV9bY7yJ3kqNKj8VQKQZ/97/YNQ6aNly/Wm3vPgr8Q5oD
	6pWNsU4XzXaHpW6rgMzGqLXKgqt58TELR8Zjmv09IHQOZkA3myC8hBgqhna43nEDv5Hsmgfhh6z
	KI2T3tqORIshHfvYSWXy8C7jYBA06OxCDDg==
X-Received: from jagn26.prod.google.com ([2002:a05:6638:415a:b0:624:4147:11b3])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:2209:b0:57f:d85:2393 with SMTP id 5614622812f47-5899a08c60emr2577353b6e.8.1797963873446;
 Tue, 22 Dec 2026 10:24:33 -0800 (PST)
Date: Tue, 22 Dec 2026 18:24:32 +0000
In-Reply-To: <20261222023749.299493-1-zhugl3@xiaopeng.com>
X-Mailing-List: linux-efi@vger.kernel.org
List-Id: <linux-efi.vger.kernel.org>
List-Post: <mailto:linux-efi@vger.kernel.org>
List-Help: <mailto:linux-efi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-efi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-efi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-efi+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261214082234.52772-1-zhugl3@xiaopeng.com> <20261222023749.299493-1-zhugl3@xiaopeng.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261222182432.235884-1-rathodpriyank@google.com>
Subject: Re: [PATCH v3] efi/cper: check the context information record before
 its size is used
From: Priyank Rathod <rathodpriyank@google.com>
To: Guanglei Zhu <zhugl3@xiaopeng.com>, Liu Weibin <liuwb@xiaopeng.com>
Cc: Ard Biesheuvel <ardb@kernel.org>, linux-efi@vger.kernel.org, 
	linux-kernel@vger.kernel.org, fangxy@xiaopeng.com
Content-Type: text/plain; charset="UTF-8"

Hey Guanglei and Weibin,

On Tue, 22 Dec 2026 10:37:49 +0800, Guanglei Zhu wrote:
> From: Liu Weibin <liuwb@xiaopeng.com>
>
> cper_print_proc_arm() walks the context information records of a
> processor error section and takes the size of each one from the record
> itself:

Looks good to me now. The size_t arithmetic and collapsed ALIGN_DOWN()
check close the signed overflow and avoid reading past short sections.

Reviewed-by: Priyank Rathod <rathodpriyank@google.com>

Thanks,
Priyank
