Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796994767;
	b=1g1+vbhy12Q10daXIs44QXJTP5PFrjb+jwbtpHzkYHPWfVNMzUKQzI9omeGuEfLCRVOk
	 g7VWgQIyG7sbUk9O7RmsnhwHcF0/nYlVEQQtVQN71qhEK1XTOGwEIVRqeYrpGbN79eIhM
	 DzRU3T/GTpMJZMXQDmNWv/6oLihjJiYS30MGTAg+uHWmY9Ja/Ruo502juEOb/PtVYJwR5
	 iEgEWntMuV6Y/SFY0pJN7y0KYezLzSPLWz7eXOt3B1iXAITaqUA/k3RMWj/nc0GmPDNnC
	 2M1gduKKCwg0gMgBIhezPbPGSe59l6uZKl29U4nAD3IcYmrJaMmGUmu4Bq9n3ANVPiw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796994767;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=sDA9dMQo7nXUDJVNRR2WYJHiMaNZAVI1Tm5p7dEdv9E=;
	b=QmFHyX3/4wCTWuAuspOZCeRDB6X35+/xETFUaEmnCVj6O0MEbzXOljBRXThT3Mdyn/oO
	 WqAIpd964RfkC2rp6bRUArVufZQiGBOD8FBW6lnb6WQFHVXAgWhBGwixJP6EXB7uuMk2I
	 rnOokFWIAleoIoVxTmsq2mPbq9pSdGYvpMwYzKf3tE8S4zi6fPEOjWv0yT7xvK3ynOehU
	 XbtE8Jz50FY7O2VeuHHLgZYi/9LavOGeLkrgJvivXv6hPA2WYOmhScSlqG+wsnR7xN+AF
	 q/euPqKkpUGeF2BAlG1gBV13/O3hYpF+Z789y0i8W5YkPePiTmbR+hwZqcnztHn+r5g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l2hV3NIh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.53
Received: from mail-lf1-f53.google.com (mail-lf1-f53.google.com [209.85.167.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 177B8606A33E
	for <linux-efi@vger.kernel.org>; Fri, 11 Dec 2026 13:12:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 177B8606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l2hV3NIh
Received: by mail-lf1-f53.google.com with SMTP id 2adb3069b0e04-5c39f4c0791so60123e87.1
        for <linux-efi@vger.kernel.org>; Fri, 11 Dec 2026 05:12:46 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796994765; cv=none;
        d=google.com; s=arc-20260327;
        b=N3TtHIFBTa7VUtbBjJYKGZpn1/uk4ANAX7/o98DN0MVp6zxBjf/xvqUL8I1Negh4oX
         O5Koq8R2gcwBlDL+BF5gcnqnlpN+L4Em0h7J0oO67Ye+ilhBhDdx5o6AWRSl7QSqU/Sh
         toWO7dRTdzFFuwN7LubYxo9SFvuSDt3rTVfdPs4cbvebcsXttFevjV41p3X0wNRCEOCd
         zIeAxoPvBoK2uWqnANWUhIHU9O0whUE/CdIxkoOSoI3NpYNIXnDnlBOuL7KdIoA+W96G
         8lZvKCs04WXMDN2ecNthpwvyc0NhXz4lEu0rlnjdlgDjTMhqf/Od1A3Z/eQ2A4xtR349
         VXOA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=sDA9dMQo7nXUDJVNRR2WYJHiMaNZAVI1Tm5p7dEdv9E=;
        fh=W4kB7hajV2S+0DEmGF4DjYLxy8KNG00RE+Fyir/HZ88=;
        b=WoS8VEOR5acbscGmvbUImWKNdTxCi+uTvaC4wNp46vPEGrJ8QEPrlqwWduf7SU3zz4
         HWMzbiEEw5U5geoWN/Misnnrl1jiTdum5rm0Vn0nFF6xuf+lzAbeNNhO3DFGB3I04cYC
         tAICZkLHfoK+TIfbgDwV1K3Ydb+fu/4PCD4Hq2Cd7xAArEhub28xXpOYZ1W1TH6/DF8b
         uUGl0aVZ9xC9nPKaMAlF76RNeRAaEC/xaCDJvGenRi5SUjETSXE6Fi/QD0qn+U8cQvGZ
         oPbgL4N41ANAa4j443QCANSmv8RhMGNDnEWKdZgLc9EzMZddErpcqtEh+ODSmbr0IqS6
         GQMw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796994765; x=1797599565; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=sDA9dMQo7nXUDJVNRR2WYJHiMaNZAVI1Tm5p7dEdv9E=;
        b=l2hV3NIhTWES7nl6i5iNaIShWtzyQFGjjNSf8AYqY8XxoJiXJ9sbZcSafzbyULrMs7
         n3770X++cF/w6nJaolUWhQZbCtyvOwBwyDYnef7sH8GALpA8n0X+0e4Z9wpj94Dvp3qW
         36e3WB7QNdkx1IMma62LicXU5rXHY4nbH3p6QR9xtovYzP1VilB9TaacfzGQaJc/hhKJ
         wakzu6P24wT5WyOgAHpN/OV4feK+Oo77oTJYRVOXNDXocpCcCeRDSOaCUvbwxxwP18fc
         bPuHivXNH9oBCCyLeL2kGzFqcViHTixp6/I8KYAkZ1ttJIjaFj0BpJyth4I8FWIf1S9v
         BDrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796994765; x=1797599565;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sDA9dMQo7nXUDJVNRR2WYJHiMaNZAVI1Tm5p7dEdv9E=;
        b=HQijTKHhPoHSGmtGvhWmJjrbNsOjeqG8p+uPkEOWLJ5wvs5zbmnhkS5kjqcaXwHPOH
         9lsCaU7L5MM2YL2xRwtUQfFcF6KCEOkMAukhHRawdWya5xMjqD81kWtQv4N6EGPsmiKk
         w9MsI4JXnVkKTSJdeMBkQxfZNo8IY2V3I70j79lZgeUmlJZJzDDIR1ef26nFmcGA7MFK
         aPTuMFsfjSA0iiesom4ijGfHF9CPSDSXdKsvFHEIbs1Mg2OZgbDA5qumrkY8kFJU7/YZ
         bIHByiNJvr172oqO8q9q9RZKAJoQGwGm2/BIF9i4c3TqrvlqE9BWgdr4rWpD/tZTNDwc
         QmSw==
X-Forwarded-Encrypted: i=1; AL+hErHYmvVTd0FgHNQkv0U41z5U2MTHA8pTM2p5vD5tX9cxNRVzYc5VmoVKOCkBXcpOD50R30JoFugZzOw=@vger.kernel.org
X-Gm-Message-State: AB4q+uFHVw6LKFCwZCLH4qlhfk8SakFcsV7c3EyCxdyLjpTX4zKYxotr
	a36gviIfsgFsSS8UYm7G4Non0xpusrcFlO3F0XubkZrESYjNSbR94yc9MqfiM9G5mVI+B73ENdh
	izNDY8ScHdp31d0gh+3kXF38ASXwgqCA=
X-Gm-Gg: AZFdTZfnbDxxbVk2yMt2JQGz2t12Ih/3AJfmLI4cPwBlF2dpVhno1W7spV5ZOGJT0iU
	xOsHi/YxVuH8LScINLMLt87edpwy8j/InJGN3WfOwQt+Auq55TKTrqhIXheNs4u7fNVR/1BDc/e
	8iK2LzMBZEWRG61mWuGyLQq/EqfWQVpcXQfA+UAWAj+sPbfcdtSMUUSFQOTlVAhioXCWZE6PPer
	7gpWq9hsfYkf903sjNMEiy54uU4OMmkCmw052gTBB7qNIe69WIsshNr3tOM4tfOCf3TdP4ovZY+
	spjLA+Z4s+kaSk1+WwJRRq9VbnGr7izTC3Q/DgBnXB0hImMEyVFNRX38J75jJoJFhVTJDLMHER4
	YyG1DoH/bCQbZSpWVN+lj8Uun7L5r4adeY+DItiEBeZ5zLPfV7c1Wc83LHBBhkbNYi0VMAxzsw/
	PYWwJKRBSTSn+CtSBS9wfLsFmzeTFJv6X9vGujH6z2c5BTozQPc3UIA/IeocM5eE17q38O+bjZF
	Fs7PNodW0TkLve6A9MVIcYA/DUj7yBBR5azUtOnVvBGeUdTMEz3oCQvsEFz0fUbTulNp50M
X-Received: by 2002:a05:6512:3da9:b0:5c3:3a8b:9e9 with SMTP id
 2adb3069b0e04-5c5055a963bmr674333e87.4.1796994765149; Fri, 11 Dec 2026
 05:12:45 -0800 (PST)
X-Mailing-List: linux-efi@vger.kernel.org
List-Id: <linux-efi.vger.kernel.org>
List-Post: <mailto:linux-efi@vger.kernel.org>
List-Help: <mailto:linux-efi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-efi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-efi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-efi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261123171042.62348-2-ardb@kernel.org>
In-Reply-To: <20261123171042.62348-2-ardb@kernel.org>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Fri, 11 Dec 2026 14:12:33 +0100
X-Gm-Features: Aa3M54rXdKxqXWlrOhM_sYXDKARH8-XW3kY1noM67MaGBcruSt-lNyvacpBZgVo
Message-ID: <CANiq72knULRii8=wmw-479P2n9N2Eqgmkw43buecFeGPJ8S_jg@mail.gmail.com>
Subject: Re: [PATCH] rust: Omit visibility pragma when calling bindgen
To: Ard Biesheuvel <ardb@kernel.org>
Cc: rust-for-linux@vger.kernel.org, linux-efi@vger.kernel.org, 
	Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
	=?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
	Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, 
	Danilo Krummrich <dakr@kernel.org>, Daniel Almeida <daniel.almeida@collabora.com>, 
	Tamir Duberstein <tamird@kernel.org>, Alexandre Courbot <acourbot@nvidia.com>, 
	=?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 23, 2026 at 6:11=E2=80=AFPM Ard Biesheuvel <ardb@kernel.org> wr=
ote:
>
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

Ard: I guess you meant for this to go through `rust-next` given the
title, so I will pick it, but if you were planning to send it via e.g.
efi or tip or akpm, please let me know, thanks!

(Cc'ing the team in case someone more wants to take a look.)

Cheers,
Miguel
