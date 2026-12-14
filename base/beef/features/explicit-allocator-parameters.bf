using System;

namespace Demo;

class FixedBufferAllocator : IRawAllocator
{
    uint8* mData;
    int mCapacity, mOffset;

    public this(Span<uint8> backing) { mData = backing.Ptr; mCapacity = backing.Length; }

    public void* Alloc(int size, int align)
    {
        int aligned = (mOffset + align - 1) & ~(align - 1);
        if (aligned + size > mCapacity) return null;
        mOffset = aligned + size;
        return mData + aligned;
    }

    public void Free(void* ptr) { }
}

class Program
{
    static Result<StringView, StringView> JoinWithDash(IRawAllocator allocator, StringView left, StringView right)
    {
        int total = left.Length + 1 + right.Length;
        char8* buf = (char8*)allocator.Alloc(total, 1);
        if (buf == null) return .Err("OutOfMemory");
        Internal.MemCpy(buf, left.Ptr, left.Length);
        buf[left.Length] = '-';
        Internal.MemCpy(buf + left.Length + 1, right.Ptr, right.Length);
        return .Ok(StringView(buf, total));
    }

    public static void Main()
    {
        uint8[64] okBuf = default;
        uint8[2] tinyBuf = default;
        if (JoinWithDash(scope FixedBufferAllocator(okBuf), "foo", "bar") case .Ok(let joined))
            Console.WriteLine("Ok({})", joined);
        if (JoinWithDash(scope FixedBufferAllocator(tinyBuf), "foo", "bar") case .Err(let err))
            Console.WriteLine("Err({})", err);
    }
}
