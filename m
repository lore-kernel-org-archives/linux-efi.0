Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797310012;
	b=3/SOSPyK0jQQQQZaSq7THoUfQgFVYvcK2vUzXJ/3Tp7oSeqBJNr+z3Z9t9Ky4s7fb3//
	 SsBzR+bYj2yDYKvbOp/qjQbcpKTkGzqtDEVoAXTd2Ts1NxpHZvjWQlpdayhzkktEfnwXY
	 L6xIjqQzzTZjh69pjpfUqvdSBoppVhOOa7PZQjrCRjdneRrSXFou/7CCo4ysibxLiQZ0S
	 TCSx021Z107wmvNXkzFNh7sAwWiHK8iwc337A7x4C5k4ZMluSzhXexJ7BleHey0OIOv/O
	 TwhDBi9hWxxYzN72KgRqfSiXmkKoaEWwUeAS6j/qNoJE2VOx/USeyJCY052/OYjW5UQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797310012;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=omOy7ix2v8p7mhRogFiVU30/sohsQaw1/BI63LX15lg=;
	b=n94pYq3no2X2OR1nOIfdrFjX3d+cGDgRtoy+3ffqayhOd0rNFnxoOB5D4eOK0SBFVXKu
	 ZKBwz8tBAJnU9ypRj0y6pDjFJ7+5ps8iJDA5Nwo/3vSSCmEXvXyqgj10LlBw/wVhIilb7
	 Tz5B4l/GiBQDqJWcV7egpOfiTjRb5CmYhjXN+aK8/lABi2wMRYvStDIvmk787VrzsCPon
	 vbZyrZSe4jbzyFP/+j/HRO6X9e/356JZ/y370324glaV5Xi3BxmmpZVx1gAEfKGUk18Id
	 2RenedWzN6eo6H6cTVqhuCv+24tBiXy5u+1Hrcgtv5gvT+71+YEcRqlp0nXWY7UsLmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BMpAPQo4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 896D1606A31D;
	Tue, 15 Dec 2026 04:46:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BMpAPQo4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1722E1F00936;
	Tue, 15 Dec 2026 04:46:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797310012;
	bh=omOy7ix2v8p7mhRogFiVU30/sohsQaw1/BI63LX15lg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=BMpAPQo4BlQZJsbqvfQ75KPHVw5ZZ7D1eEMp/N7i5SSJJOzWkxWoeaDobKridVgFd
	 CVffUJ6IL1gfTu9T27fSn+BiHuCyTEKuq8pUgNKJpe/Qzd85H7qn4Txu9zw7db8QmQ
	 vywz515KrphmI/y4vOfnKj8TeRlacGcEJsj9OCAILQP4lDu9oTPxESCkvQI2QLp61X
	 qLKWp+Etv+4MT4zKh3d1g3q2+4LQPfVloEGhbUXr6qxd1k7px5SfG/hZGZCpVgP3Bd
	 Zr9VxkhV8ihWqsqF5ackhOHu475d0xran5URkGmrS5TawIlVrT4jYDwGoQHzk5vl23
	 aLU4DbisFdMnA==
Date: Mon, 14 Dec 2026 20:46:51 -0800
From: Kees Cook <kees@kernel.org>
To: Chris Mason <mason@kernel.org>
Cc: akpm@linux-foundation.org, david@kernel.org, ljs@kernel.org,
	linux-mm@kvack.org, liam@infradead.org, vbabka@kernel.org,
	rppt@kernel.org, surenb@google.com, mhocko@suse.com,
	jannh@google.com, pfalcato@suse.de, shakeel.butt@linux.dev,
	oleg@redhat.com, peterz@infradead.org, mingo@redhat.com,
	juri.lelli@redhat.com, vincent.guittot@linaro.org,
	dietmar.eggemann@arm.com, rostedt@goodmis.org, bsegall@google.com,
	mgorman@suse.de, vschneid@redhat.com, kprateek.nayak@amd.com,
	tglx@kernel.org, bp@alien8.de, dave.hansen@linux.intel.com,
	x86@kernel.org, hpa@zytor.com, ning.sun@intel.com, ardb@kernel.org,
	ilias.apalodimas@linaro.org, tboot-devel@lists.sourceforge.net,
	linux-efi@vger.kernel.org, linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] mm: make mm_count an atomic_long_t
Message-ID: <202612142045.45B97A1B0@keescook>
References: <20261209214808.21440-1-mason@kernel.org>
X-Mailing-List: linux-efi@vger.kernel.org
List-Id: <linux-efi.vger.kernel.org>
List-Post: <mailto:linux-efi@vger.kernel.org>
List-Help: <mailto:linux-efi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-efi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-efi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-efi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261209214808.21440-1-mason@kernel.org>

On Wed, Dec 09, 2026 at 05:00:14PM -0500, Chris Mason wrote:
> Once an mm_struct has more than 2^32 references, mmdrop() frees it
> while it's still in use.
> 
> mm_count is a 32-bit atomic_t that mmgrab() doesn't check for overflow.
> Files like /proc/<pid>/mem hold a reference to the mm while open:
> 
>     open 2^32 such files
>       proc_mem_open()
>         mmgrab()               /* mm_count wraps back to 1 */
>     close one of them
>       mem_release()
>         mmdrop()               /* mm_count drops to 0 */
>           __mmdrop()           /* frees the mm while it's in use */
> 
> The fix used here is to widen mm_count to 64 bits on 64-bit kernels.

If we gain another such 64-bit user, perhaps we need refcount_long_t?

-- 
Kees Cook
