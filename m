Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797418474;
	b=yYD1Dw3ud0eSGeoBufcY8d5a7GTpcMmLEzPr/y9Stj1uEdCasul999eeq87k4rhv32DK
	 nyth1m28FxU+msZD02aay8Pgd0sW55VXrZKNb3omGldVN6rEomutyU4EakcuYaQS/5VZ6
	 MT/i+p+RNH4tGfQNzTZeCFWSSvPnnpxm7or4zco9NLEgpbwZ5qJUYYrxbR/pep1mDSzXS
	 4vaAyW/JZx0D2eQaXKIlY1K80b8C+iLgG6Jq7l/KvaVyCOf/b17UhI1Laphk442Q7te/5
	 A9aubzqri+/QeUgvDGygUfl82uXyA77+S5WiRgruiN4TpL8IbnaP55jM8PWAE1bmAXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797418474;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=2OhUar2HG4gM2jsttsiC0ir8nmbvLqXEH7H77aXESNk=;
	b=2dXEcS2paJmUnZ/JWGNhIDV2HHQKImtxQmaT2vE5LqhcX+6jEfBAJ8GZfyeeGs76Nug1
	 5Pic4jtkpfYta1EBtH4oTlQzvf8IXuN+TMqD5yuaShJ5t/8+NlVAG/0AWi54Eb9Gf5roc
	 HaEMuyVU/GbGEgDjduAB7aN1ZfGgpsrGJle1AWp0J49uj9eJr0N1x8r7nQemwhuoEY8U0
	 gFrOkTz3sSWAsxjgPL2+YfbKSGUEj1gkW/9j6B/xtyaMynTTfZRsUn3+4M9VLnHJAqhkv
	 SwYaCf0/hBTSd6LUwfTn58N/275SR1Wa6xVEpw9oxaP6gaxSatPQFgdmyVCyftPpRmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q05XGnKs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B9FE606A33F
	for <linux-efi@vger.kernel.org>; Wed, 16 Dec 2026 10:54:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q05XGnKs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0A0D61F01562;
	Wed, 16 Dec 2026 10:54:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797418474;
	bh=2OhUar2HG4gM2jsttsiC0ir8nmbvLqXEH7H77aXESNk=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=Q05XGnKsGis8RTCO+hGufkgXpbzX3OAnY73VxoP985ANH0xjotLhYB6ON7CMgVWbb
	 AjUSWvHXMy+p3vRybpJ4TengpgpdzevdgkBZF9kg7fvu6t7PVMA0+/DKA9+1Nekml+
	 p7E/k1T/LMLNWfJEqq9WnE5v56L3kZn5eYmRupUji2dwMhYCmOtn1pzgasFaHoSsij
	 BTDpOPKvBliRSJAwhr6DirJ6LnIAjhE97HbtrbMngbFPM1418zwy3mmk6tYYDhqNXf
	 wZp0KYKQPzs6N0d3QxwGGM8xTcUv+eW1r/qS5Wj8sD2MiP6x8NVtp7jZphP/vPYfNp
	 urWQ9LOER0uWQ==
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailfauth.ams.internal (Postfix) with ESMTP id 5191A198003A;
	Wed, 16 Dec 2026 05:54:31 -0500 (EST)
Received: from ams-imap-11 ([10.64.2.31])
  by ams-compute-02.internal (MEProxy); Wed, 16 Dec 2026 05:54:31 -0500
X-ME-Sender: <xms:5G0ia04kmJ3G7r2WEzZQr76v4bhXQnf5yXyDQakejHX_qWSku4tTWA>
    <xme:5G0iawtd3MGVmjcAQI-kbpEzV0Txqz-hrHQI2ZM97HnylKBgIWQU6QDB-q9pQI_pL
    FD7GcpUI9b6MW45ttED6QwAP97IZZJBo2izYOufGXs4T1xUXPsrQwRV>
X-ME-Proxy-Cause: dmFkZTELrpeymFlzRe19LfW39hyiGBYBpPSI3Q5sPvdMqCS6SxGxp86XjZ44Rd+GlpD5X3
    SJG/mAFU/RndOF1oQHdDz3aFFhLSFSnrAJYPC8TGvKs9y3pyASRGGgAAMi9Avw+c9Dhsl7
    8QsCuN7GCdaC6MD8DUY1yP8w7MccNYJyjcgvrT0pnvX/MV80gReX2oYbTCdHPPMEEKzb9f
    r7k6AAOGrNVyEJLUX5mGdZe8fmWWxyWSaKkRoiecLwE/ZPnnUIVCMVl9Z+7+jcRrUoKcrq
    IXgnmC0nE82yiIXMcIOcGEsx7f7oIwh/0NNTTYchQOAg6z4z1R8f4vo0fMrRfH8nyoxDaf
    hSMwHU8+aIpQ/l52vIBVs6DysDxhMdApcTopunfMilHCCrg1V6wmZbyXVmvdXerdSGSGp2
    sCZcV3q/455zbS0avBWNOT4vTwAq8cAvCtTKGXf9HxX7tuW1ctWSaqG4e9WbPqAo6E5w3q
    HaYDqbdY2AezIUqFwoIxxnFwtrc89CRq3s2fNCfvcY+v+Fkul6jscdHrdh126GRsb7zeuP
    6ZKbizSY8AlR0qBeDz8SElloVxzcb95dnl/RBmE17Wl1+oVZEbwzPdW4a1p2d86+CMwAmh
    OY12iNIrsdm+DcGL2Y05OOzgrIRQUjESm9qCViynM35Do86fpNL76TWGDe+Q
X-ME-Proxy: <xmx:520iaw38jOFf_8vXtW7gG1EpqcBa4bJ6R41c19h-hhFZ6I0pg8mIZA>
    <xmx:520ia6gj3nDrd3-1zDMtbKzi9xaFiUA2c63lG391h4TAnaPi96kg1A>
    <xmx:520ia58jqcVTgFy9szCLdJnepB8Id7uuP3bFUIGdysDxrBwMTOkghA>
    <xmx:520ia-J3QwsT51DYQJYtXHWT5s3Cu1oAyYfdyaXTHAH4rLITJSrKtg>
    <xmx:520ia2yHqkonvKGpLbcs_HV1E23Lb5ARYnSLyhjmlNOQvvEm1ctzWhkl>
Feedback-ID: ice86485a:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 592D1F80096; Wed, 16 Dec 2026 05:54:28 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: linux-efi@vger.kernel.org
List-Id: <linux-efi.vger.kernel.org>
List-Post: <mailto:linux-efi@vger.kernel.org>
List-Help: <mailto:linux-efi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-efi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-efi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-efi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: Ac1UoOj68LKR
Date: Wed, 16 Dec 2026 11:54:08 +0100
From: "Ard Biesheuvel" <ardb@kernel.org>
To: "Miguel Ojeda" <miguel.ojeda.sandonis@gmail.com>
Cc: rust-for-linux@vger.kernel.org, linux-efi@vger.kernel.org,
 "Boqun Feng" <boqun@kernel.org>, "Gary Guo" <gary@garyguo.net>,
 =?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>,
 "Benno Lossin" <lossin@kernel.org>,
 "Andreas Hindborg" <a.hindborg@kernel.org>,
 "Alice Ryhl" <aliceryhl@google.com>, "Trevor Gross" <tmgross@umich.edu>,
 "Danilo Krummrich" <dakr@kernel.org>,
 "Daniel Almeida" <daniel.almeida@collabora.com>,
 "Tamir Duberstein" <tamird@kernel.org>,
 "Alexandre Courbot" <acourbot@nvidia.com>,
 =?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>
Message-Id: <8fb35e11-9456-4d54-98df-dde4dfe48df5@app.fastmail.com>
In-Reply-To: 
 <CANiq72mwRwpeDMNjC4z+n9sUvEznJ15U0-cauTyUm_exjDVeXQ@mail.gmail.com>
References: <20261123171042.62348-2-ardb@kernel.org>
 <CANiq72mwRwpeDMNjC4z+n9sUvEznJ15U0-cauTyUm_exjDVeXQ@mail.gmail.com>
Subject: Re: [PATCH] rust: Omit visibility pragma when calling bindgen
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable


On Mon, 14 Dec 2026, at 14:26, Miguel Ojeda wrote:
> On Mon, Nov 23, 2026 at 6:11=E2=80=AFPM Ard Biesheuvel <ardb@kernel.or=
g> wrote:
>>
>> bindgen is used to create Rust FFI definitions from Linux kernel
>> headers, so that Rust code can call into C code.
>>
>> bindgen is a generic tool that is typically used on C library headers=
 in
>> user space, where hidden ELF symbols are never part of the public
>> library API, and therefore ignored.
>>
>> The situation in the kernel is different: hidden visibility is used w=
hen
>> using PIC codegen, to force the compiler to omit GOT slots for
>> references to symbols with global linkage (and to allow the "i" inline
>> asm constraint to be used with global objects).
>>
>> So withhold the #pragma when __BINDGEN__ is defined, so that bindgen
>> does not disregard the kernel's hidden symbols.
>>
>> Signed-off-by: Ard Biesheuvel <ardb@kernel.org>
>
> Applied to `rust-next` -- thanks everyone!
>
>     [ Ard writes:
>
>         This is not currently an issue, but it results
>         in very confusing errors when you do hit it, so best to have i=
t in.
>
>           - Miguel ]
>
> By the way, `bindgen` only seems to skip functions (for C), not all
> symbols. Not sure if we want that behavior upstream or not. It is also
> not clear if that omission was intended upstream, and I was about to
> open an issue about it, but there is one:
>
>   https://github.com/rust-lang/rust-bindgen/issues/3405
>
> What do you think?=20

That may be an oversight. Symbols with hidden visibility are omitted
from the dynamic symbol table, and so the loader will throw an error
if you would ever try to refer to such a symbol.

There is one nasty corner case, though: ELF symbol preemption requires
that when a program defines a symbol with the same name as the one in
the library's API, the program's version must supersede the library's
version, and the library must update all its internal references.

If Rust is supposed to support that, exposing hidden data symbols could
subtly break, because the [Rust] program would expect the preemption
behavior, whereas the library will always refer to its own internal copy.



