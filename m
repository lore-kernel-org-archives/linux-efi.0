Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797254781;
	b=y7WrRJYl5psN1t3QPaP9k1MCAEGVM/2iK8/MC1b2wrg/bTxsLeWWcxA6LvLGUjisMXul
	 u3wU8gfpQtSeNZ0b6AEev/mGZbvp+IZASPhNq1vHVKKn42N9RiSD5HUonP4Xuk4t4SBqh
	 /IhnKseFWRSfAxIri2jZEtuLwHGcZqb+pI5wSDwA1DCsZaGc2Nx2IGKp3fX+WtfYQ5ywz
	 PjyuF6IMjUXxpQd22H+tTdKd5TsA1OL+mH33k7vBLC2XfeBZrMEtRLY2IkJFhj9zY9f4Y
	 NNp8slAmohlHfRZhjaHpk756kPScqkX/pI8ObjQsoYflor6a/MYIa+iV8YYR0OpFE1g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797254781;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=b5t0N2Xbm3chjRrjGXpRRfMNiJYZTtYYku8Uhh6wY80=;
	b=ZG2R77JoUTU9b3SNdg0fWWDB0RZHiYmKwuSH5j8UY5TC6B2XgQXpIuOOE+dNrTMSazcq
	 uO3zTUGTGMaDQjveFYeay8K42b/VgEMBq2eI+immDT8yplzbZIr8TZfcwQaicsBStrsy1
	 utvMF2ixVXjwxBQpKPKRg9IaBn2jhXruZnu/3RwcCvvOmnWZiLn8ZhhzjuqoUYU+Vuavt
	 utrdrljCFdzEQPO3C6Ek8Haaai8iSrEkvQoYIZ4rV1ZtMrqHDdfKhwWkkKVbYRV662TLG
	 efXYmBjPd5ATovo18bp+B304wTOeq7/EVb8PvrcdieVrZl2xIb6yTLHojHuqUyeyS2g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n7MtgjCA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.52
Received: from mail-lf1-f52.google.com (mail-lf1-f52.google.com [209.85.167.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 959A3606A31D
	for <linux-efi@vger.kernel.org>; Mon, 14 Dec 2026 13:26:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 959A3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n7MtgjCA
Received: by mail-lf1-f52.google.com with SMTP id 2adb3069b0e04-5c1ad0d0b72so301343e87.0
        for <linux-efi@vger.kernel.org>; Mon, 14 Dec 2026 05:26:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797254779; cv=none;
        d=google.com; s=arc-20260327;
        b=fKF+HMxmX0Crl+HnNXX+2mjid29bLRNx/uuGOBbjdopfVUNTDD0NoOAuze7ird4Ain
         P2M71MG6ke6zUpQV5bMOrrwmJzSinaOL6m/M2GA5P7AtLX1jYut56gx2vN+ttFCGb5Cb
         rG5Iu8OBqmf1dYxkf5aa5eLTS1P/V3IJJf2ZB0G2mLOIxZHuAgOhsM+IYjnmUSQcmivn
         SkalksYfMwMrPiUWQVJjRACMthkGr+emBFd9koGRxFRcJZlslcencuZjcDrGt+N8lFAC
         qsnhM+mdJWyPjYkB1GLgUm4HkxjPDBzadtmSLqxT+l5MekFnDJTlVeKv9a8wLVZcmUNw
         TPXA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=b5t0N2Xbm3chjRrjGXpRRfMNiJYZTtYYku8Uhh6wY80=;
        fh=nu8vjYwCBrLuFaymU1ck16cuaHIgXeCCnl/DAb0LF9o=;
        b=jWL2ROMi/Bc4rQBoI/gfYAbAhwqWMMHPQNaoBzyzuTuKzR54726TwkqcP98EXdTjp1
         9cqdhku8QUcHESQ+B2LNZmqG852hxqVjJ9W4/0qHJyLfBDK2NgxBCv3a/ys/vCqZFPuH
         8iwKNaQ4uiQ3Rp2TGf68aNrOoJmoroUXEPGq5zLpJzkQj3p0Fu9vxAwhgSOeqJsEfphD
         PxteDpVRZYAvqkahy1KX1pvYNebr+6wqAPLCC2Mjej+q4T8aFg94aeLZ9Stjuqiyh+4/
         OWKgQY6QAeVQ2drfz4WaLsLrXggIAb5r8RMdXLVhUUHhtxiEiZqBSHms0jqEVCBeuLFM
         9ADA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797254779; x=1797859579; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=b5t0N2Xbm3chjRrjGXpRRfMNiJYZTtYYku8Uhh6wY80=;
        b=n7MtgjCAL/ArXOfrql/UrZuaZm0Q6/Jgh7gx3oaEfKQ/6uyHd1JQX5g1omWdwaTnHo
         M1GmzK1Kh3YVFAc+cPHrXY3fEiRyPqNlRn2gn7S9N3FPn1FzDs6v/caDnfo9tOy4ggn/
         HWHzUX+BYDLbEO3fcxtvdgh5rZd4mU/1AAwH2znFGZSyErE7EoaXzgwsXzpn9Q7Z63dg
         CgKorcavRh0r+s/8JVP0snCy4TtHl1evpU40xGzcT5AdqSyIYuqHYWCSR24BXS06nHbU
         3e2ZIv7B2U8kfKT5PumVK8oylM+HMDed5/EkfjIt0QYgQ4FvAWFHQbgOP//wilsM4P1N
         uFsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797254779; x=1797859579;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=b5t0N2Xbm3chjRrjGXpRRfMNiJYZTtYYku8Uhh6wY80=;
        b=q36NiI/RPY/AS94/kdyuOuX0Jb+sk0kGLMC1FkQ8JenhX80/mg+XrNl6PeAqq46lwX
         rFIliybbqBKuwwC6SSRj2Nd/LqMiACN0NrM4oBAjN+vf5v+/wwkjOwUuU3e8doDBYNqt
         hEd9Le85D4DkyoYf3ApUOdrPA4RPGDqAHP/Ys8syrs/dUGiWTDXxmepTa9BQU/aJCOzG
         76q4LFf6HwlZsu31739gSSw2e9+gzapWsqn+8IvMGcTPLpKwN0/SkxEbOe7N02u/9jc2
         I89DptZb2qthQZgHMj6jTzNEDWhN9eM3nHy2I6LzAq23BshQ5Vj/OsUIhc5mDoxuRGLC
         GQ+Q==
X-Forwarded-Encrypted: i=1; AL+hErGn2iaZb4U3y2dBHi3e1bnZp3gx7I3VCDs1IfraXdoE/oQYQooZlP17fVa+LGIXq9WEbjc+v2Ylz8A=@vger.kernel.org
X-Gm-Message-State: AB4q+uF466s7YUasjV0ZAt7narRZitlr7Q7cmL/pU4YPrCSGHskicnV4
	cEA6FE5K07/jCrBYFQxv4RnlWpTvx3RI6TNm8oiiAoUAFErCNjUEbiuTa/2DyOtOYp3dmadZx4l
	YaxQVkZgkIzSpDhbv0UKzOaA1kKC7K40=
X-Gm-Gg: AZFdTZd4vIJNH7wcqLtgFzzBNXzY2s/SYSdagpmEzh2+ZK5vCP4E6tlFxPyLfw9Vao2
	AlFlNuA4GKGKJ7ykEP/Bnn34bsGDGNtnm46YUYawegyx2LB2KZ/TjFd9FvdD/OqqdUVOSlEOkLb
	YedLoVcg3bN2ETHTLdJEVHhrUhDUmAt9IF7g0bkNCviJSm0OHcFzDQ676+urkE1q4czqcSyFrdc
	sGsRRLLYX1VIBHiaPhSp1tui07+IItwJzKYbXQHaUz+J5FChKcEqsuk1TRDBoBGgR8izPuuZBSB
	3XeyKJiDWs/kRjOMvEfTzaDPmjX/+HvQY+/6Ipe2qeEC3oQIBXs5WwYnz4gWbnRQkHuvpHNJbQK
	aCr+b6JeYrbifAV1ihCjdq6ySNYbNzvNC+OJ5R+3PQDWQSzhSHn8KmjwnNfKAvvhxEXQTLKSp5L
	vwnm/OwML2oF2Ri+oaa36h5O8Hquz6dr8bSqE7a6jW0uhBZUq4g3dNH9t3OEA1FYd4hsqMnC+fh
	VeCnAwJcUcMYsqv9Ye3cMgc9hJR19/c3mMZG4S/zP5LqMfzGl3hQddLbZHCx2v6Y/CLRkg9Ej/e
	B9CPOITw7xz0bW8S
X-Received: by 2002:a05:6512:1384:b0:5c3:99ad:64cf with SMTP id
 2adb3069b0e04-5c5127d15e8mr2241703e87.6.1797254778580; Mon, 14 Dec 2026
 05:26:18 -0800 (PST)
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
Date: Mon, 14 Dec 2026 14:26:07 +0100
X-Gm-Features: Aa3M54rOwbSdnoXtFw65qH7Bwyp2EzLtytLMoLwPa1h7jR1JveD-x5kn3eyfKng
Message-ID: <CANiq72mwRwpeDMNjC4z+n9sUvEznJ15U0-cauTyUm_exjDVeXQ@mail.gmail.com>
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

Applied to `rust-next` -- thanks everyone!

    [ Ard writes:

        This is not currently an issue, but it results
        in very confusing errors when you do hit it, so best to have it in.

          - Miguel ]

By the way, `bindgen` only seems to skip functions (for C), not all
symbols. Not sure if we want that behavior upstream or not. It is also
not clear if that omission was intended upstream, and I was about to
open an issue about it, but there is one:

  https://github.com/rust-lang/rust-bindgen/issues/3405

What do you think? (Also Cc'ing the rest of the team, which I noticed
they weren't.)

There is also an open PR to add a flag to generate the hidden ones:

  https://github.com/rust-lang/rust-bindgen/pull/3304

I added both as `Link:`s.

Cheers,
Miguel
