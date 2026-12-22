Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797974448;
	b=txQkDmG4QWv13pRLKOTcoujJiL14aNWWRUTZEMS1kKvMiF7/QyEHxgb/X37hBNAd+0wW
	 FdeZDISxHg9shvNbS+Jv7Ay7lhFl+RgWTBmVXalA5MIdoEbVXqnNr8CPtBS9sLOgKK8uV
	 b0ecyPYZXBnR81mOhmTRPm7yz3hmgBYuDcVbXyWhcmTMp/6+tawAZl4dM/And/Z3HNzw/
	 hrnFRmR+a0znhGjH6Z6LTBh7oppjclGRIGVjt2rowhvXdkAnvaAmTm6ONxKJHg495N1Sq
	 9oJUM21MquyNPsAgZs3s0N+cFo2Ivp3hZLDgybWqr1YWYhvWy8U2OdOsm7lyrHgaIaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797974448;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=0X7GNLn91YjqviYS7SMC6Hrnh3ILNh5orBAaqQyP2ec=;
	b=f6wU0/o2zU9GmwSugt35kuLR9BmNfr7B0GaudLG//bJSSOpIZSdJdr9t6XZhuzdlylXF
	 OFQjmg/rxQW8tuzomySABVZ6Xi9vJ8LmWuhopDhXjcIZiDYh/Wf58E3jwUS5GzR5YZr0I
	 Vit3RZtSYDppGF3KZIWpUgh4TaDZijT215MSzKUYBdTkVg7emZI+m5z+eTsScVDfmgP+T
	 VQt6f+uRqJNHGVMW/xweeKXo38kCNHEgNYLnPDgl2kiDCWeCZKtlapr3Q3IvEME1mCdZa
	 I4SUnU4g8QJBHwoWFI082XaA7Bj6bGHk3He26jkbXM6BEzgfEmNPUPZEkCAqDad8kBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=anzskgwa;
	arc=none smtp.remote-ip=209.85.215.198
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA3EE606A68A
	for <linux-efi@vger.kernel.org>; Tue, 22 Dec 2026 21:20:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA3EE606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=anzskgwa
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-ce4049e7ab8so1135245a12.3
        for <linux-efi@vger.kernel.org>; Tue, 22 Dec 2026 13:20:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797974447; x=1798579247; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0X7GNLn91YjqviYS7SMC6Hrnh3ILNh5orBAaqQyP2ec=;
        b=anzskgwa7pRXeNNDwJVAnat/l3cxgQq9j8rzTcg4T4z2UuO7ksg9O/Cm8CeQ13whv4
         P76s8P7OGKK1RIT4A+a8l8UTw/9wnbQ0pTb8N0nGLnZ51dsCHSN0JjZbHRNDdInfF5Wj
         I6NzCC/3vEHidgqFElGW0vvmc/+M9D2fB6CeOufdQ9KgzQXhLG6PgHxYrje97NYsa+wW
         FMfqP82QL8BLs21bl3lQeMLRpzx1Y7wzoRYGz4PJiIzQJkY5d0ReGJfsQcWpLmoFca0R
         mwwqa4j8qid3WYa4eGLBqyXIQJ5miZjluX5HrE2QOkq8h4jPAl5yb9yNV8aG7zEUGyvM
         fmqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797974447; x=1798579247;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0X7GNLn91YjqviYS7SMC6Hrnh3ILNh5orBAaqQyP2ec=;
        b=GhYmht3Z8uy6s40/PAVOGquhXw2seZebdoP5yyLUVJJ2ZqN66vIIUZsrParDRz1SVA
         /n0NVUvn+pz9d5u2/+TTt2Bi4ZQn3ZRb8u0o9lroNNKwaa+rUZTLBcViB52rjewKumXQ
         5IYx8hp+dbuQBUZOD74kShBTdsyZAgsu2psqkeSZCzVaU89cXiNIG0FO28NMD2qpuzYD
         6SUqvcREK4Z8M9cDSo6TO6beb9IV9IB8yHFVyE9Eq/Z5KcRi8b1VYs/stTrmmo0O4wv8
         ez92xDMifuVzV/sAsWbZkuHc71T1VFgCRhDIxCkMkLcWsxCH//lY2mldBJVLo2IJuqIc
         kCGg==
X-Forwarded-Encrypted: i=1; AL+hErGrIc3pYxenlgspOt4DRdqJpYuYXiANkhBRyiUXayWmVRxovq37MYd5T9w6Rolcs5K45ET7hPRinJI=@vger.kernel.org
X-Gm-Message-State: AB4q+uH/JA21le1OE8jfprGR+uvBM39XSKK6gNUsj85DTRN5nZZL28ss
	RsmlhVKWxTU4wYeflJcQhnjsU8pmntXTjZ76gNYDTgy1HjunsBV1KqVjWzQSnkrKrEBDUvnNeD8
	s3kpYBgLFex8DzQOxcQVwIaybrxjrH4J4+g==
X-Received: from pgbeq14.prod.google.com ([2002:a05:6a02:268e:b0:ce4:3d55:2730])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6300:218d:b0:40a:4e99:50f6 with SMTP id adf61e73a8af0-430de5e872emr3396368637.69.1797974446922;
 Tue, 22 Dec 2026 13:20:46 -0800 (PST)
Date: Tue, 22 Dec 2026 21:20:46 +0000
In-Reply-To: <20261221-kbug-l2405-v2-1-cad4488f5af0@illinois.edu>
X-Mailing-List: linux-efi@vger.kernel.org
List-Id: <linux-efi.vger.kernel.org>
List-Post: <mailto:linux-efi@vger.kernel.org>
List-Help: <mailto:linux-efi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-efi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-efi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-efi+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261221-kbug-l2405-v2-1-cad4488f5af0@illinois.edu>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261222212046.604718-1-rathodpriyank@google.com>
Subject: Re: [PATCH v2] efi: pstore: Skip variable names that do not fit the
 read buffer
From: Priyank Rathod <rathodpriyank@google.com>
To: Weidong Wang <weidongw@illinois.edu>
Cc: Ard Biesheuvel <ardb@kernel.org>, Kees Cook <kees@kernel.org>, Tony Luck <tony.luck@intel.com>, 
	"Guilherme G. Piccoli" <gpiccoli@igalia.com>, Ilias Apalodimas <ilias.apalodimas@linaro.org>, 
	linux-efi@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hey Weidong,

On Mon, 21 Dec 2026 16:42:27 -0600, Weidong Wang wrote:
> +	if (ucs2_strnlen(varname, DUMP_NAME_LEN) == DUMP_NAME_LEN ||
> +	    ucs2_utf8size(varname) >= DUMP_NAME_LEN)
> +		return 0;

+1 on Sashiko's finding.

The length check itself (gating ucs2_utf8size() behind ucs2_strnlen() and
rejecting >= DUMP_NAME_LEN) looks solid once that is addressed.

Thanks,
Priyank
