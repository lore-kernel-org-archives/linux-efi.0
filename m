Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796903668;
	b=iaQylsBmcJdXR8DOL2sAQTFM1CsqmbCsrPzhppvakhCKMozbwjGS2AedVjZN4Gr5hrn/
	 wQz1i6vxcRZO/Nb8TXtEEO4c4u6AY7u3HNpyL4YAtLflaJy7PFbiadPctagfzmirLKjxh
	 NeS1hLW4ot/+Xgrgtva0dnQ+vqJF54RRlJBDSkAPtJuH1c9b3mEhTsNhY8yKB+7Xn70uw
	 qGQ1TD3KNKOpdXZzv0KKlFregvsPy3i+zHXdu+HInZ6OK2HPcy+UB+dTcNtqDy0cq3vv7
	 cwAQDbTvfYWD5OSjw3mpUMLN0Hs+iTDHIQHI9YF1ZWT0FXNWVSXCTExANqXpQCdsfTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903668;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=o2tBm3iq3sL4//Hu9zpiS/SUL4oOGj/3XtjlX739DnU=;
	b=CZB2YvI14fTy2IiAcwglQx+ChZ7GO6+tOM293Cw7cRae/z5Ap6K3FIGw8/FwfskwOTrI
	 RzOaMB+i6S2OtJTNXVyplpKQbwCkjpUM+PnPD1tajPANMGuwYdEJvubn3CE3ubuSX/DvO
	 ia5nmcgoIfSeJ6nkJn2zgrq3KzzWklA+8otLzdb1t1vOPHmO2CrLZ9ybqdl+ArSw2fTJX
	 3mFQitByVkki0AFCnUDk0nwsf2zy5DI2+sXpcAus+1K7ep1FWnbegLCZG3Y1hXULl4kc0
	 mCQPLyjFu5ghwTAxZ+SdzyYGDFdK9Q5RPzx8blorNbmA2XvJi0+n5EMw3V2bZEZKtLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="YudZ/cvz";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B862D606A31A;
	Thu, 10 Dec 2026 11:54:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YudZ/cvz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8799F1F0092B;
	Thu, 10 Dec 2026 11:54:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796903668;
	bh=o2tBm3iq3sL4//Hu9zpiS/SUL4oOGj/3XtjlX739DnU=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=YudZ/cvzECQrI3NKQkF2GpOpRuhCCZQZSAkg5yN3m4JvUMX+FCj/9i2ysC3I58GuX
	 6I0nN8mKHDvRx7rwA1VRszxH5+g/hsVQ4DsiP4UyWrWHz5+FEkFtu1syn+qfcgbSvU
	 ufRpSxvZ8vSskRU9IrSjraWIafTX4x9HzWBoTMov8MrIUDpE4Qb6juMND9bIGgKmdC
	 mSHJiJ0GtEFStKPKk/3AZMRV3sdqb8AZQDBf8XuMcUrylsGUx/bbGNLNOZCRXYL3hE
	 0Dzfn4+L1KpmX7ahYdxQFU7ayTXiDtiiYsgyy6djDMoOvVd2mO+Ll+ghYP/8gawEZv
	 Q44HKAC2O17bA==
Message-ID: <5a40575a-3340-4daf-a711-f702f6e5f8bc@kernel.org>
Date: Thu, 10 Dec 2026 12:54:13 +0100
X-Mailing-List: linux-efi@vger.kernel.org
List-Id: <linux-efi.vger.kernel.org>
List-Post: <mailto:linux-efi@vger.kernel.org>
List-Help: <mailto:linux-efi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-efi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-efi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-efi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] mm: make mm_count an atomic_long_t
To: Chris Mason <mason@kernel.org>, akpm@linux-foundation.org,
 ljs@kernel.org, linux-mm@kvack.org
Cc: liam@infradead.org, vbabka@kernel.org, rppt@kernel.org,
 surenb@google.com, mhocko@suse.com, jannh@google.com, pfalcato@suse.de,
 shakeel.butt@linux.dev, oleg@redhat.com, kees@kernel.org,
 peterz@infradead.org, mingo@redhat.com, juri.lelli@redhat.com,
 vincent.guittot@linaro.org, dietmar.eggemann@arm.com, rostedt@goodmis.org,
 bsegall@google.com, mgorman@suse.de, vschneid@redhat.com,
 kprateek.nayak@amd.com, tglx@kernel.org, bp@alien8.de,
 dave.hansen@linux.intel.com, x86@kernel.org, hpa@zytor.com,
 ning.sun@intel.com, ardb@kernel.org, ilias.apalodimas@linaro.org,
 tboot-devel@lists.sourceforge.net, linux-efi@vger.kernel.org,
 linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261209214808.21440-1-mason@kernel.org>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <20261209214808.21440-1-mason@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/9/26 23:00, Chris Mason wrote:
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

Yeah, requires a bit of work and quite some memory but this should be possible.

Reviewed-by: David Hildenbrand (Arm) <david@kernel.org>

We should definitely CC stable.

There are some smaller contextual things due to

commit 44926897b6c21a5fc2ab034bf0b72d358309655c
Author: Lorenzo Stoakes (ARM) <ljs@kernel.org>
Date:   Tue Nov 24 12:26:19 2026 +0000

    mm/vma: drop mm asynchronously in vma_start_read()


Which makes this easier to go through Andrew trees. Or I Andrew defers Lorenzo's
patch to the second week in the merge window.

@Andrew, just let me know.

-- 
Cheers,

David
