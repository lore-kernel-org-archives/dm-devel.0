Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797625582;
	b=haRi9jDLLZhzd09vu+ncz4OhUc4AHYCfrNzfRqF7MGLI8y+AinA80bKmMf/xbpIZk0x7
	 saJXF8mw9YDAMs7l7XYia8UTt5YLNRwDRP6wsFvFdPEaQjdmZUIU/DVfkhlvQ7jZCWWKU
	 gNh5PEf6FrG4shYwQf23o1WRXUt7LxRJgfaUnPJMKJ6xS+oE4Q9mmwUWqqHwvPvXdKiBB
	 ufPhlfNO+2GW9OsXsMRUn4DMCQf10Xn8+IP8GkepSUblk5cm0aKpIHnCRe7ltrdVzWjRS
	 EcW0L9DNEkcveA7u43Kd/HdDL2XxwPIZjNhaOOMYvyAF8tW0OpY27Tgz/TtjK84tXsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797625582;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=hXPZOKlSBUOezLK2ueXC66hxUZKFNasCnpVbuopzVhs=;
	b=L7iK18+5C8X8ocqkOqvIy9r2e5ygZbueN50k+zqfbVFJwx0tDUE56U2Zroat0teT6Slx
	 JrZLEKazwqr4Bftw/mDBvfuTVxSfWGEx+VNZGdZQeuqZ+9M7vWsY140sovEZOOxBZFYXR
	 F/5IWQ8eTdwTZTlyKiVrnF5DEozwOCv39sDWCzsaq3/E5aIkla7C4abyJFx8k1vTyigkK
	 Xpw/K7eZc2QmjpbDwJdz+slIapiL+sii7Wid/EbSuMc8M+CyH0hjq6mOYv6JZQ/0ssiD1
	 anyx76Ve1wM+04iQX45KrtPnwSPptwZ9aNVDc3kFDcnxxV0j4r0UtjQt7dffbuuOYrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fUCbBzXP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EB00606A32D;
	Fri, 18 Dec 2026 20:26:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fUCbBzXP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DE5281F000D9;
	Fri, 18 Dec 2026 20:26:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797625581;
	bh=hXPZOKlSBUOezLK2ueXC66hxUZKFNasCnpVbuopzVhs=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=fUCbBzXPmBMQ4BgwftIaYeTMSNr88SLwxE4rcx9PtiEA28fPraW6pUiFnhOAoE3Cf
	 C/xQqm8A1QMuG0/Ifaf8uZIOdYNineXSko4TZw0+ZbOsiL4AOMxlVgf2+QMDwZp2D/
	 3IrRknrT3CCP7gLEFhITkl2HuxSI2Eyqp0vgf2MBansvs//l96beCr4XVNh3Na8KUX
	 w2ppFzpc0NX/PvGL0FsO5F+OiyZQPxMrF3XBFIKuABM/xtD9yYcEoLQJ/nt5DNDRNO
	 JZKmLIimiI1NfNMLyfRZ1EyZ+A8ULeEe2HzYXz8fehsX3yCCaUhk6Ke7TPFR/wU13A
	 VyD7B04I25aZw==
Date: Fri, 18 Dec 2026 12:26:21 -0800
From: Kees Cook <kees@kernel.org>
To: luob87709@gmail.com
Cc: Alasdair Kergon <agk@redhat.com>, Mike Snitzer <snitzer@kernel.org>,
	Mikulas Patocka <mpatocka@redhat.com>,
	Benjamin Marzinski <bmarzins@redhat.com>, dm-devel@lists.linux.dev,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v3 2/2] dm-integrity: reject dirty bitmap and skip
 journal replay in inline mode
Message-ID: <1797521252.f008d4c141365338@kernel.org>
References: <20261217082656.470-1-luob87709@gmail.com>
 <20261217082656.470-3-luob87709@gmail.com>
X-Mailing-List: dm-devel@lists.linux.dev
List-Id: <dm-devel.lists.linux.dev>
List-Post: <mailto:dm-devel@lists.linux.dev>
List-Help: <mailto:dm-devel+help@lists.linux.dev>
List-Subscribe: <mailto:dm-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:dm-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:dm-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261217082656.470-3-luob87709@gmail.com>

On Thu, Dec 17, 2026 at 04:26:58PM +0800, Bin Luo wrote:
> In addition, when SB_FLAG_DIRTY_BITMAP is clear, dm_integrity_resume()
> calls replay_journal(), which only skips recovery mode ('R') and not
> inline mode ('I').  If dm_integrity_failed(ic) is set (e.g. after a
> superblock read error), replay_journal() jumps to clear_journal and calls
> init_journal(ic, s, 1, erase_seq), which accesses ic->journal[0] (NULL).

An LLM found the same two problems for me, too. It has tested your patch
on linux-next under QEMU, with an NVMe disk that has 64 bytes of metadata
per block, and it fixes both:

- A superblock with SB_FLAG_DIRTY_BITMAP crashes dm_integrity_resume()
  without the patch, and is refused with it.

- If the disk fails writes, and the table has "recalculate", the first
  resume crashes without the patch:

    device-mapper: integrity: Error on writing superblock: -5
    KASAN: null-ptr-deref in range [0x0000000000000008-0x000000000000000f]
    RIP: 0010:init_journal.part.0+0x165/0x6c0
     replay_journal+0x1f2/0x18a0
     dm_integrity_resume+0xbd9/0x22e0

  With it, only the error is reported.

Data still reads back after a suspend and a reload of the table.

Could you change the example in the message, though? A read error of the
superblock doesn't get there anymore, since commit fc79aeb86a2c
("dm-integrity: validate the superblock on resume"): dm-io clears the
buffer when a read fails, so superblock_changed() is true, and
dm_integrity_resume() skips replay_journal(). A write error does, as
above.

And then double-check the Sashiko findings. It does look like the
journal_section_sectors length is right, e.g.

Thanks!

-Kees

-- 
Kees Cook
