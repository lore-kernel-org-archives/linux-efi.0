Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797616580;
	b=u2RV6rzoBhyMOzYq6xmr68wTtVXsuRW53MiuR1bblOqSwjfpAUT/h/Jafc40bNoVvkHh
	 8TAlBIsth6SEXRld690pxPz/anMDqxCWVJuurP/wYGs+ha0tBZJdrFQ2W9GE5rHIsV4/A
	 obnfGC+vz1jzXDfPnIIceiALVrUNCBabtWQzqGhal6LCdO2eDmBD+AdnLckTr8/cTN7Mq
	 BmXCmCl3stNvqAr38+ns15qzuAi/KI/NpdC89FuqC9TeMIuebP6RNQyxNCWiyFXrAYK8k
	 DJim93AGYXEtJJSPE452K6lmXLFFTS7UE02q0m479LVu8jcLO7VPefMNUCClov3Tkew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797616580;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=G1GLqcUcSZEhSV1fkI8J6hubeANstmct5fVp2CP4h+U=;
	b=ucIYchVu4n3e5Glu0JxYLDDMFfvj4zq/h+X89AdYuE9L1lKsFseL/NMlRTK6JmEuUm9J
	 +XyrFuJTK4PbomUkThGutaJ4AXGy2FAFutwTIqbBvPJ5+uSiV/tegNnqJ7hbHhkuqK/uB
	 H0yQoBhsTClFDjp1AqolUcMdbR3ntOM+QJ3Jm/WLra3b1RS7jCOo48acYtKSRsYHxLirZ
	 IpCAhmWawxnZxLVYUAfYW2ai1bOD4r/VHa/LsJO56ksOWJZSKBMkckWPR1T8EarxMdGOn
	 fNmuxxFGrIOm19ejmrrP5wVh/3Zv894mdWbF8U/dl8axSa7RTl3V5zexyvOyz0EVx3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=U2wsYQX7;
	arc=none smtp.remote-ip=209.85.216.71
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F545606A32E
	for <linux-efi@vger.kernel.org>; Fri, 18 Dec 2026 17:56:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F545606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=U2wsYQX7
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b7f8421792so1676417a91.2
        for <linux-efi@vger.kernel.org>; Fri, 18 Dec 2026 09:56:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797616580; x=1798221380; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=G1GLqcUcSZEhSV1fkI8J6hubeANstmct5fVp2CP4h+U=;
        b=U2wsYQX7CMOPGBN28l35N2QMGGwhwclqGJsc2f+xC1ibHM3Y7Nvner0bjXmEG/9x91
         gS0Q+pcixSzrGZsJb2BUf5V35iKQgrOfQHTO8ngfI2jjQGuTTTxNzVWCvbAEIxLZU/zy
         gz/9quqyC86QmKUtQo4GG+7JVDX3Gpo01zZ2rVNmqZowoD14G6TBvVKD+CJxOngFiLxc
         7Pax+t8YSiuAtr7WsInFzoDHQlj3n6x/Pk0cYsYOYEKnD9Yh+KzLCoTlr46UjXxJJ/Rk
         tiSFoBDuutMzTLaX+xHYLgkqWpP/p9xgCIMEIEsYDxouNBkuyKx45JYjHLmmv2/BTRDk
         dfNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797616580; x=1798221380;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=G1GLqcUcSZEhSV1fkI8J6hubeANstmct5fVp2CP4h+U=;
        b=i0WB6G+ve55xCZC/0R4kLnAUJstrvUuP1/6TdSoJuBQiFv7nrXla8MJMiFii4R9spB
         0DGZw7dzo9kbpSGmQRrcHJ9ttsW8/W8r+0Dcg6zJWkl/YklSughtJE0qRB8Zs20uEw8t
         WEqLVpOJgmTMFtdQcorgvBxpj8I4FtyV4TrriG7dLQGykKWz9pM5RZjY4c3EkpLyhyTZ
         xN7IYOonxTgKZlcPFunRIgjhNc0kyVf1+T3k1YVJQn6ROYsAk77BLk2g3THeT1AVkcIZ
         +WnYnndyo6zqiNc8hvPs9tUtWk8E8524PPmL+55aiAsY8eWdhiv3kZ5yUjZ/NixC+BBO
         doMA==
X-Forwarded-Encrypted: i=1; AL+hErGhxsKhBE//I5Cxu1nYr1hN9Bo1ABonMARyViNb5ZqhD9/82KiOuQf/dgf8d2lw9VIsq6SjKC8CiXs=@vger.kernel.org
X-Gm-Message-State: AB4q+uH4LBb5wljpeA37oB2cBKy2OpV25lLGW1zrbAF8tJfxqALZRiEc
	2BOu+POsIPAqYiaRr/a5/dplOQUniR6UCcUzy0Q8YsAe6PAIao9vBDCALMoCUhgZ2PCxlvb5rCi
	10T2Xm439r0ejiV7uoKy6AqTFk48toik35w==
X-Received: from pjwx15.prod.google.com ([2002:a17:90a:c2cf:b0:3b9:7f85:dec5])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90a:ec87:b0:3b4:fa3:36de with SMTP id 98e67ed59e1d1-3b9702da23emr5149313a91.51.1797616579517;
 Fri, 18 Dec 2026 09:56:19 -0800 (PST)
Date: Fri, 18 Dec 2026 17:56:18 +0000
In-Reply-To: <20261213-kbug-l2405-v1-1-fc211ffdaace@illinois.edu>
X-Mailing-List: linux-efi@vger.kernel.org
List-Id: <linux-efi.vger.kernel.org>
List-Post: <mailto:linux-efi@vger.kernel.org>
List-Help: <mailto:linux-efi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-efi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-efi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-efi+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261213-kbug-l2405-v1-1-fc211ffdaace@illinois.edu>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261218175619.1886037-1-rathodpriyank@google.com>
Subject: Re: [PATCH] efi: pstore: Skip variable names that do not fit the read buffer
From: Priyank Rathod <rathodpriyank@google.com>
To: Weidong Wang <weidongw@illinois.edu>
Cc: Ard Biesheuvel <ardb@kernel.org>, Kees Cook <kees@kernel.org>, Tony Luck <tony.luck@intel.com>, 
	"Guilherme G. Piccoli" <gpiccoli@igalia.com>, Ilias Apalodimas <ilias.apalodimas@linaro.org>, 
	linux-efi@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hey Weidong,

On Sun, 13 Dec 2026 17:49:50 -0600, Weidong Wang wrote:
> efi_pstore_read_func() converts an EFI variable name into a 66 byte
> stack buffer with ucs2_as_utf8(). For names that fill the buffer the
> result has no NUL terminator, so the sscanf() calls read past the
> buffer for names with a long numeric tail, and record->priv is left
> unterminated.

Looks good to me. Skipping oversized names after
efivar_get_next_variable() advances the cursor cleanly, and bounding
both UTF-16 length and UTF-8 byte length below DUMP_NAME_LEN guarantees
NUL termination for both the stack buffer and record->priv without
affecting anything efi_pstore_write() creates.

One small note on the Fixes tag: 5ee9c198a420 was the old efivars.c
implementation, while efi-pstore.c / ucs2_as_utf8() / record->priv came
from 859748255b43 ("efi: pstore: Omit efivars caching EFI varstore
access layer").

Reviewed-by: Priyank Rathod <rathodpriyank@google.com>

Thanks,
Priyank
