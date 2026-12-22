Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797926512;
	b=YZPMjDQ1eSMSpGhuJGH4waBAEByjr91RyswU+lLV+8gQAk3qEDfH+j04NBxV8idl1L7r
	 YXUyoSUe8xTHy4+5aA1cn7deQ2uU5u41ArLKC0FWz/xSGyl7MZv9OJHqk6oALMOR1/ZIe
	 KaNDMmb3/btKVh/NfQFMk/Ysyjn7OfJ594Sg1ZwA0HkMGLDojaUs4PBWlnnBuwiFQCEnt
	 R49hEx6hFIKnPJIXDMh1SRj2iPB3Z/eoZgcGhzAP8GcMRyl4eCgDfendqSEpP3LeAACaR
	 mYIfiYBCsvyc5RBr4rwiLcekll86Po8XgS2sUIMzCxumJrT37qDtpQ8TKxN+WahqTEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797926512;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=8KYqV43p+QcvMboUPzcYyWt2+zqLRCZWJxuMLBemxPI=;
	b=XZPYPB85uTvJdOb/VZK8zeme8ksEQgYnLkmv1jNshYSi97iDdsJj6zM40IwxN5BQXxe9
	 R0Vj3RgnArRElXVeW8fO/PFpPXlbOYG5F30mSXaBK5S03oHXB8Dvuj2LJ5GfTmhlT3cWb
	 UbJ/MxY6hWpVCNLi5DoH/z45EbLzq+dyFbYCARcIKDWCDmZdLVSbNzBuJd3Gm2tgISCiK
	 5AcT3dqOovK6zViws96vcjoizS2gvordJAfdpu1dPmMZgzc2o4E262jfm9Gy363Iy4e3b
	 5LDNnom4VkJQrUYKXwlQct14D13QycwX78up5LLbIUE8Lk3VB9LsahAXmXhx82fM2hw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="qkZM/fEh";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E406606A689
	for <dm-devel@lists.linux.dev>; Tue, 22 Dec 2026 08:01:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=qkZM/fEh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A65411F00AC4;
	Tue, 22 Dec 2026 08:01:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797926512;
	bh=8KYqV43p+QcvMboUPzcYyWt2+zqLRCZWJxuMLBemxPI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=qkZM/fEhaizK6JjjdXHXHk+W3yJzQvc3oH3jyrGa7QlmT0sMT0jTZMYWKpZsXTR4E
	 fNeU+jWLYpGYLhArm88ZaxZRyCpfHXrDnNuKUJ0nYXmwrkr6a9wNJks3aWjLl9Jy3l
	 XBoyVLBnFOPad062n8UmacIOM00NdnVhR+DPUBs8=
Date: Tue, 22 Dec 2026 09:01:29 +0100
From: Greg KH <gregkh@linuxfoundation.org>
To: Denghualuo <249707737z@gmail.com>
Cc: dm-devel@lists.linux.dev, Alasdair Kergon <agk@redhat.com>,
	Mike Snitzer <snitzer@kernel.org>,
	Mikulas Patocka <mpatocka@redhat.com>, security@kernel.org
Subject: Re: dm-mpath: slab-out-of-bounds write in
 multipath_init_per_bio_data()
Message-ID: <2026122259-fable-autopilot-84a4@gregkh>
References: <CAFme0OQa+t4z6GwaKbtg1x+xT3uFY20RH567K_axTS83px3Ygg@mail.gmail.com>
 <2026122125-playlist-hacksaw-dc09@gregkh>
 <CAFme0OQhEYfFfgpKp0vWqSe=x=VkNu1=a27i48+k_T=Snxw=yA@mail.gmail.com>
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
In-Reply-To: <CAFme0OQhEYfFfgpKp0vWqSe=x=VkNu1=a27i48+k_T=Snxw=yA@mail.gmail.com>

On Mon, Dec 21, 2026 at 08:40:21PM -0800, Denghualuo wrote:
> Hi Greg,
> 
> Sorry about that. Resending with the fix below and the DM maintainers and
> dm-devel Cc'd.
> 
> I tested the fix: 6.12.121 built with the patch (same KASAN config),
> reproducer run 3x: no KASAN. Unpatched 6.12.121 crashes 6/6.

That's a very old kernel, always work on the latest release from
kernel.org.

> From: Denghualuo <249707737z@gmail.com>

Full/real name here and in your signed-off-by line please.

thanks,

greg k-h
